const { CalculationMethod, Coordinates, PolarCircleResolution, PrayerTimes, Rounding } = require("adhan");
const { activeMembers } = require("./notifications");

const day = 86_400_000;
const cycleDays = { daily: 1, weekly: 7, monthly: 30 };
const methods = {
  muslimWorldLeague: "MuslimWorldLeague",
  jordan: "Other",
  egyptian: "Egyptian",
  ummAlQura: "UmmAlQura",
  karachi: "Karachi",
  northAmerica: "NorthAmerica",
};

function utcCivilDate(instant, timeZone) {
  const parts = new Intl.DateTimeFormat("en", {
    timeZone, year: "numeric", month: "numeric", day: "numeric",
  }).formatToParts(instant);
  const fields = Object.fromEntries(parts.map(({ type, value }) => [type, Number(value)]));
  return Date.UTC(fields.year, fields.month - 1, fields.day);
}

function cycleEndingBy(khatma, now) {
  const days = cycleDays[khatma.type];
  if (typeof days !== "number") throw new Error("Unsupported Khatma type");
  const schedule = khatma.schedule;
  if (!schedule) {
    const start = khatma.startDate.toMillis();
    return Math.max(0, Math.floor((now - start) / (days * day)));
  }
  if (schedule.version !== 1) throw new Error("Unsupported Khatma schedule");
  const firstEnd = schedule.firstEndUtc.toMillis();
  if (now < firstEnd) return 0;
  const anchor = schedule.anchorDate.toMillis();
  if (khatma.type === "monthly") {
    return Math.max(1, Math.floor((now - anchor) / (days * day)));
  }

  const civilDate = utcCivilDate(now, schedule.timezoneId);
  let cycle = Math.floor((civilDate - anchor) / (days * day));
  const calculate = CalculationMethod[methods[schedule.calculationMethod]];
  if (typeof calculate !== "function") throw new Error("Unsupported prayer calculation method");
  const params = calculate();
  params.rounding = Rounding.None;
  // The Flutter Adhan preset for Jordan uses sunset plus five minutes.
  if (schedule.calculationMethod === "jordan") params.adjustments.maghrib = 5;
  params.polarCircleResolution = PolarCircleResolution.AqrabBalad;

  while (cycle > 1) {
    const date = new Date(anchor + cycle * days * day);
    const coordinates = new Coordinates(schedule.latitude, schedule.longitude);
    const end = new PrayerTimes(coordinates, date, params).maghrib.getTime();
    if (!Number.isFinite(end)) throw new Error("Could not calculate Maghrib deadline");
    if (now >= end) break;
    cycle--;
  }
  return Math.max(1, cycle);
}

async function closeCycle(tx, group, khatma, cycle, fieldPath) {
  const prefix = `c${cycle}_s`;
  const readings = group.collection("readings");
  const assignments = group.collection("assignments");
  const cycleDocs = (collection, start, end) => collection
    .orderBy(fieldPath.documentId()).startAt(start).endAt(end);
  const [members, slots, vacant, canonical, legacy] = await Promise.all([
    tx.get(group.collection("members")),
    tx.get(group.collection("slots")),
    tx.get(cycleDocs(assignments, prefix, `${prefix}\uf8ff`)),
    tx.get(cycleDocs(readings, prefix, `${prefix}\uf8ff`)),
    khatma.schedule ? null : tx.get(cycleDocs(readings, `${cycle}_`, `${cycle}_\uf8ff`)),
  ]);
  const expected = new Map();
  for (const [uid, member] of activeMembers(members, slots)) {
    expected.set(`${prefix}${member.slot}`, { uid, slot: member.slot });
  }
  for (const assignment of vacant.docs) {
    const { slot, readerUid } = assignment.data();
    if (!expected.has(assignment.id) && Number.isInteger(slot) && slot >= 0 &&
        slot < 30 && assignment.id === `${prefix}${slot}` && readerUid) {
      expected.set(assignment.id, { uid: null, slot, readerUid });
    }
  }

  const byId = new Map(canonical.docs.map((reading) => [reading.id, reading]));
  const legacyByJuz = new Map();
  for (const reading of legacy?.docs ?? []) {
    const juz = reading.get("juz");
    if (!legacyByJuz.has(juz)) legacyByJuz.set(juz, []);
    legacyByJuz.get(juz).push(reading);
  }
  let late = 0;
  for (const [id, assignment] of expected) {
    const juz = (assignment.slot + cycle - 1) % 30 + 1;
    const old = legacyByJuz.get(juz) ?? [];
    const current = byId.get(id);
    if (current?.get("doneAt") != null || old.some((reading) => reading.get("doneAt") != null)) {
      continue;
    }
    if (current || old.length) {
      for (const reading of current ? [current, ...old] : old) {
        tx.update(reading.ref, { status: "late" });
      }
    } else {
      // Keep client completion IDs available for valid offline writes.
      tx.set(readings.doc(`late_${id}`), {
        assignmentId: id, cycle, juz, ...assignment, status: "late",
      });
    }
    late++;
  }
  return late;
}

module.exports = { closeCycle, cycleEndingBy };
