const { initializeApp } = require("firebase-admin/app");
const { FieldPath, FieldValue, getFirestore } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");
const { logger } = require("firebase-functions");
const { defineString } = require("firebase-functions/params");
const { onDocumentCreated, onDocumentUpdated } = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const { activeMembers, claimTransition, notifyUsers, validRequest } = require("./notifications");
const { cycleEndingBy, closeCycle } = require("./cycles");

initializeApp();
const db = getFirestore();
const messaging = getMessaging();
const document = "khatmas/{id}/helpRequests/{assignmentId}";
const region = defineString("FUNCTIONS_REGION", { default: "us-central1" });
const trigger = { document, region, retry: true };
const push = (uids, notice) => notifyUsers(db, messaging, FieldValue, uids, notice);

async function notifyHelp(event, request, claimed) {
  const { id, assignmentId } = event.params;
  if (!validRequest(request, assignmentId)) return;
  if (Date.now() - Date.parse(event.time) >= 24 * 60 * 60 * 1000) return;

  const group = db.collection("khatmas").doc(id);
  const [khatma, members, slots] = await Promise.all([
    group.get(), group.collection("members").get(), group.collection("slots").get(),
  ]);
  if (!khatma.exists) return;
  const active = activeMembers(members, slots);
  const requester = active.get(request.requesterId);
  if (!requester || assignmentId !== `c${request.cycle}_s${requester.slot}`) return;

  const actor = claimed ? active.get(request.claimerId) : requester;
  if (!actor) return;
  const name = nonempty(actor.displayName) || "عضو في الختمة";
  await push(claimed ? [request.requesterId] : [...active.keys()], {
    id: event.id,
    type: claimed ? "helpClaimed" : "helpRequested",
    title: "ختمة",
    body: claimed
      ? `قام ${name} بالتبرع لقراءة الجزء الخاص بك`
      : `${name} يطلب المساعدة في الجزء ${request.juz}`,
    khatmaId: id,
    assignmentId,
  });
}

function nonempty(value) {
  return typeof value === "string" ? value.trim().slice(0, 200) : "";
}

exports.helpRequestCreated = onDocumentCreated(trigger, async (event) => {
  const request = event.data?.data();
  if (request?.status === "open" && request.claimerId == null) {
    await notifyHelp(event, request, false);
  }
});

exports.helpRequestClaimed = onDocumentUpdated(trigger, async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (claimTransition(before, after)) await notifyHelp(event, after, true);
});

async function processKhatma(group, now) {
  const state = group.collection("notificationState").doc("cycles");
  const pending = await db.runTransaction(async (tx) => {
    const [snapshot, progress] = await Promise.all([tx.get(group), tx.get(state)]);
    const khatma = snapshot.data();
    if (!khatma || khatma.active === false) return null;
    if (progress.get("pending")) return progress.get("pending");

    const latest = cycleEndingBy(khatma, now);
    const previous = progress.get("closedThrough");
    const number = previous == null ? latest : previous + 1;
    if (number < 1 || number > latest) return null;

    const count = await closeCycle(tx, group, khatma, number, FieldPath);
    const notice = count ? { number, count } : null;
    tx.set(state, { closedThrough: number, pending: notice });
    return notice;
  });
  if (!pending) return;

  const khatma = (await group.get()).data();
  if (!khatma || khatma.active === false) return;
  const adminId = khatma.adminId;
  if (typeof adminId === "string" && adminId) {
    const name = nonempty(khatma.name) || "الختمة";
    await push([adminId], {
      id: `lateCycle:${group.id}:${pending.number}`,
      type: "lateCycle",
      title: "انتهت دورة الختمة",
      body: `انتهت دورة «${name}» وبقيت أجزاء غير مكتملة (${pending.count}).`,
      khatmaId: group.id,
      cycle: String(pending.number),
    });
  }
  await db.runTransaction(async (tx) => {
    const snapshot = await tx.get(state);
    if (snapshot.get("pending")?.number === pending.number) {
      tx.update(state, { pending: null });
    }
  });
}

exports.checkLateCycles = onSchedule({
  schedule: "0 * * * *",
  timeZone: "UTC",
  region,
  timeoutSeconds: 540,
  maxInstances: 1,
  concurrency: 1,
}, async () => {
  const now = Date.now();
  const groups = db.collection("khatmas").orderBy(FieldPath.documentId()).limit(100);
  let page = await groups.get();
  let errors = 0;
  while (!page.empty) {
    for (let offset = 0; offset < page.size; offset += 10) {
      const results = await Promise.allSettled(
        page.docs.slice(offset, offset + 10).map((group) => processKhatma(group.ref, now)),
      );
      for (const [index, result] of results.entries()) {
        if (result.status === "rejected") {
          errors++;
          logger.error("Cycle check failed", {
            khatmaId: page.docs[offset + index].id, code: result.reason?.code,
          });
        }
      }
    }
    if (page.size < 100) break;
    page = await groups.startAfter(page.docs.at(-1)).get();
  }
  if (errors) throw new Error(`Cycle check failed for ${errors} khatma(s)`);
});
