const assert = require("node:assert/strict");
const test = require("node:test");
const { cycleEndingBy, closeCycle } = require("../cycles");

const timestamp = (date) => ({ toMillis: () => Date.parse(date) });

test("fixed-length cycles become due at the boundary", () => {
  const khatma = { type: "weekly", startDate: timestamp("2026-12-01T00:00:00Z") };
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-07T23:59:59Z")), 0);
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-08T00:00:00Z")), 1);
});

test("recurring Maghrib honors the local civil date and Jordan preset", () => {
  const schedule = {
    version: 1,
    anchorDate: timestamp("2026-12-10T00:00:00Z"),
    firstEndUtc: timestamp("2026-12-11T14:34:00Z"),
    latitude: 33.5138,
    longitude: 36.2765,
    timezoneId: "Asia/Damascus",
    calculationMethod: "jordan",
  };
  const khatma = { type: "daily", schedule };
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-11T14:33:59Z")), 0);
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-11T14:34:00Z")), 1);
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-12T12:00:00Z")), 1);
  assert.equal(cycleEndingBy(khatma, Date.parse("2026-12-12T18:00:00Z")), 2);
});

test("closing a cycle preserves legacy completions and keeps missing completion IDs free", async () => {
  const doc = (id, data) => ({ id, ref: `readings/${id}`, get: (key) => data[key], data: () => data });
  const fixtures = new Map([
    ["members", [
      doc("a", { slot: 0 }), doc("b", { slot: 1 }), doc("c", { slot: 2 }),
    ]],
    ["slots", [doc("0", { uid: "a" }), doc("1", { uid: "b" }), doc("2", { uid: "c" })]],
    ["assignments/c2_s", []],
    ["readings/c2_s", [doc("c2_s1", { doneAt: null, status: "pending" })]],
    ["readings/2_", [doc("2_a", { juz: 2, doneAt: timestamp("2026-12-11") })]],
  ]);
  const group = { collection: (name) => ({
    orderBy: () => ({ startAt: (key) => ({ endAt: () => `${name}/${key}` }) }),
    doc: (id) => `${name}/${id}`,
    name,
  }) };
  const writes = [];
  const tx = {
    get: async (query) => ({ docs: fixtures.get(query.name ?? query) }),
    update: (...args) => writes.push(args),
    set: (...args) => writes.push(args),
  };
  assert.equal(await closeCycle(tx, group, {}, 2, { documentId: () => "id" }), 2);
  assert.deepEqual(writes, [
    ["readings/c2_s1", { status: "late" }],
    ["readings/late_c2_s2", {
      assignmentId: "c2_s2", cycle: 2, juz: 4, uid: "c", slot: 2, status: "late",
    }],
  ]);
});
