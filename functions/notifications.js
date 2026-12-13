const { createHash } = require("node:crypto");

const channel = "khatma_updates";
const invalidTokens = new Set([
  "messaging/invalid-registration-token",
  "messaging/registration-token-not-registered",
]);

function activeMembers(members, slots) {
  const owners = new Map(slots.docs.map((slot) => [slot.id, slot.get("uid")]));
  const active = new Map();
  for (const member of members.docs) {
    const data = member.data();
    if (data.standby !== true && Number.isInteger(data.slot) &&
        data.slot >= 0 && data.slot < 30 && owners.get(String(data.slot)) === member.id) {
      active.set(member.id, data);
    }
  }
  return active;
}

function validRequest(request, assignmentId) {
  return Number.isSafeInteger(request.cycle) && request.cycle >= 1 &&
    Number.isInteger(request.juz) && request.juz >= 1 && request.juz <= 30 &&
    typeof request.requesterId === "string" && request.requesterId.length > 0 &&
    assignmentId === `c${request.cycle}_s${(request.juz - request.cycle % 30 + 30) % 30}`;
}

function claimTransition(before, after) {
  return before?.status === "open" && before.claimerId == null &&
    after?.status === "claimed" && typeof after.claimerId === "string" &&
    after.claimerId.length > 0 && after.claimerId !== after.requesterId &&
    before.requesterId === after.requesterId &&
    before.cycle === after.cycle && before.juz === after.juz;
}

async function notifyUsers(db, messaging, fieldValue, uids, notice) {
  if (!uids.length) return;
  const profiles = await db.getAll(...uids.map((uid) => db.collection("users").doc(uid)));
  const recipients = new Map();
  for (const profile of profiles) {
    const token = profile.get("fcmToken");
    if (typeof token !== "string" || !token.trim()) continue;
    if (!recipients.has(token)) recipients.set(token, []);
    recipients.get(token).push(profile);
  }
  if (!recipients.size) return;

  const id = createHash("sha256").update(notice.id).digest("hex").slice(0, 32);
  const { title, body, ...data } = notice;
  const targets = [...recipients.entries()];
  const result = await messaging.sendEach(targets.map(([token, profiles]) => ({
    token,
    notification: { title, body },
    data: { ...data, id, recipientUids: JSON.stringify(profiles.map((profile) => profile.id)) },
    android: {
      priority: "high",
      ttl: 60 * 60 * 1000,
      notification: { channelId: channel, tag: id },
    },
    apns: {
      headers: {
        "apns-collapse-id": id,
        "apns-expiration": String(Math.floor(Date.now() / 1000) + 3600),
      },
      payload: { aps: { sound: "default", threadId: notice.khatmaId } },
    },
  })));

  const failures = await Promise.all(result.responses.map(async (response, index) => {
    if (response.success) return null;
    const code = response.error?.code || "unknown";
    if (!invalidTokens.has(code)) return code;
    const [token, profiles] = targets[index];
    await db.runTransaction(async (tx) => {
      const current = await tx.getAll(...profiles.map((profile) => profile.ref));
      for (const profile of current) {
        if (profile.get("fcmToken") === token) {
          tx.update(profile.ref, { fcmToken: fieldValue.delete() });
        }
      }
    });
    return null;
  }));

  const codes = [...new Set(failures.filter(Boolean))];
  if (codes.length) throw new Error(`FCM delivery failed: ${codes.join(", ")}`);
}

module.exports = { activeMembers, claimTransition, notifyUsers, validRequest };
