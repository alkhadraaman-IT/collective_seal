const assert = require("node:assert/strict");
const test = require("node:test");
const { activeMembers, claimTransition, notifyUsers, validRequest } = require("../notifications");

function doc(id, data) {
  return { id, data: () => data, get: (field) => data[field] };
}

test("only seated non-standby members with matching slot ownership are active", () => {
  const members = { docs: [
    doc("requester", { slot: 0 }),
    doc("standby", { slot: 1, standby: true }),
    doc("stale", { slot: 2 }),
    doc("invalid", { slot: 30 }),
  ] };
  const slots = { docs: [
    doc("0", { uid: "requester" }),
    doc("1", { uid: "standby" }),
    doc("2", { uid: "newOwner" }),
    doc("30", { uid: "invalid" }),
  ] };
  assert.deepEqual([...activeMembers(members, slots).keys()], ["requester"]);
});

test("help claim transition validates the assignment and ignores later updates", () => {
  const open = { requesterId: "owner", cycle: 31, juz: 2, status: "open", claimerId: null };
  const claimed = { ...open, status: "claimed", claimerId: "volunteer" };
  assert.equal(validRequest(open, "c31_s1"), true);
  assert.equal(validRequest(open, "c31_s2"), false);
  assert.equal(claimTransition(open, claimed), true);
  assert.equal(claimTransition(claimed, claimed), false);
  assert.equal(claimTransition(claimed, { ...claimed, status: "fulfilled" }), false);
  assert.equal(claimTransition(open, { ...claimed, requesterId: "other" }), false);
});

test("FCM batches tokens once and preserves a refreshed token during cleanup", async () => {
  const snapshots = [
    { ...doc("a", { fcmToken: "shared" }), ref: "a" },
    { ...doc("b", { fcmToken: "shared" }), ref: "b" },
    doc("c", {}),
  ];
  const updates = [];
  const db = {
    collection: () => ({ doc: (id) => id }),
    getAll: async () => snapshots,
    runTransaction: async (run) => run({
      getAll: async () => [snapshots[0], { ...doc("b", { fcmToken: "new" }), ref: "b" }],
      update: (...args) => updates.push(args),
    }),
  };
  const messaging = { sendEach: async (messages) => {
    assert.equal(messages.length, 1);
    assert.deepEqual(JSON.parse(messages[0].data.recipientUids), ["a", "b"]);
    assert.equal(messages[0].notification.body, "رسالة");
    return { responses: [{ success: false, error: {
      code: "messaging/registration-token-not-registered",
    } }] };
  } };
  await notifyUsers(db, messaging, { delete: () => "delete" }, ["a", "b", "c"], {
    id: "event", title: "ختمة", body: "رسالة", khatmaId: "group",
  });
  assert.deepEqual(updates, [["a", { fcmToken: "delete" }]]);
});
