const assert = require('node:assert/strict');
const { randomUUID } = require('node:crypto');
const { test } = require('node:test');

const host = process.env.FIRESTORE_EMULATOR_HOST ?? '127.0.0.1:8080';
assert.match(host, /^(127\.0\.0\.1|localhost):[0-9]+$/, 'Use a local Firestore emulator');
const project = process.env.GCLOUD_PROJECT ?? 'demo-collective-seal-rules';
assert.match(project, /^demo-[a-z0-9-]+$/, 'Use a Firebase demo project');
const database = `projects/${project}/databases/(default)`;
const documents = `http://${host}/v1/${database}/documents`;
const serverTimestamp = Symbol('serverTimestamp');
const seed = Symbol('seed');
const start = new Date('2024-01-01T00:00:00Z');
const runId = randomUUID();

function token(uid) {
  // The local emulator accepts unsigned Firebase identities for rules testing.
  const encode = (value) => Buffer.from(JSON.stringify(value)).toString('base64url');
  const iat = Math.floor(Date.now() / 1000);
  return `${encode({ alg: 'none', typ: 'JWT' })}.${encode({
    iss: `https://securetoken.google.com/${project}`,
    aud: project,
    sub: uid,
    user_id: uid,
    iat,
    exp: iat + 3600,
    firebase: { sign_in_provider: 'custom' },
  })}.`;
}

async function request(path, actor, body) {
  const headers = { 'Content-Type': 'application/json' };
  if (actor) headers.Authorization = `Bearer ${actor === seed ? 'owner' : token(actor)}`;
  const response = await fetch(`${documents}${path}`, {
    headers,
    method: body === undefined ? 'GET' : 'POST',
    body: body === undefined ? undefined : JSON.stringify(body),
    signal: AbortSignal.timeout(10000),
  });
  return { status: response.status, body: await response.json() };
}

function value(data) {
  if (data === null) return { nullValue: null };
  if (data instanceof Date) return { timestampValue: data.toISOString() };
  if (typeof data === 'boolean') return { booleanValue: data };
  if (typeof data === 'string') return { stringValue: data };
  if (Number.isInteger(data)) return { integerValue: String(data) };
  if (typeof data === 'number') return { doubleValue: data };
  return { mapValue: { fields: fields(data) } };
}

function fields(data) {
  return Object.fromEntries(Object.entries(data)
    .filter(([, field]) => field !== serverTimestamp)
    .map(([key, field]) => [key, value(field)]));
}

function write(path, data, mode = 'create') {
  const result = { update: { name: `${database}/documents/${path}`, fields: fields(data) } };
  const mask = Object.entries(data)
    .filter(([, field]) => field !== serverTimestamp)
    .map(([key]) => key);
  const transforms = Object.keys(data)
    .filter((key) => data[key] === serverTimestamp)
    .map((fieldPath) => ({ fieldPath, setToServerValue: 'REQUEST_TIME' }));
  if (mode === 'update') result.updateMask = { fieldPaths: mask };
  if (mode !== 'seed') result.currentDocument = { exists: mode === 'update' };
  if (transforms.length) result.updateTransforms = transforms;
  return result;
}

const read = (actor, path) => request(`/${path}`, actor);
const commit = (actor, ...writes) => request(':commit', actor, { writes });
const query = (actor, group, collectionId) => request(group ? `/${group}:runQuery` : ':runQuery', actor, {
  structuredQuery: {
    from: [{ collectionId, allDescendants: !group }],
    where: {
      fieldFilter: { field: { fieldPath: 'cycle' }, op: 'EQUAL', value: value(1) },
    },
  },
});

async function allowed(operation, status = 200) {
  const result = await operation;
  assert.equal(result.status, status, JSON.stringify(result.body));
  return result.body;
}

async function denied(operation) {
  const result = await operation;
  assert.equal(result.status, 403, JSON.stringify(result.body));
  assert.equal(result.body.error.status, 'PERMISSION_DENIED');
}

const owner = 'owner-member';
const helper = 'helper';
const second = 'second-helper';
const standby = 'standby';
const stale = 'missing-seat-owner';
const outsider = 'other-khatma-member';
const member = (slot, role = 'member', standby = false) => ({
  slot, role, standby, displayName: role,
});
const profile = { name: 'Creator', gender: 'female', fcmToken: null };

function groupData(adminId, legacy = false) {
  return {
    name: 'Khatma',
    adminId,
    gender: 'female',
    type: 'daily',
    joinCode: 'test-invite',
    pinnedNote: null,
    maxMembers: 30,
    startDate: start,
    ...(legacy ? {} : {
      schedule: {
        version: 1, city: 'Damascus', latitude: 33.51, longitude: 36.29,
        timezoneId: 'Asia/Damascus', calculationMethod: 'muslimWorldLeague',
        anchorDate: start, firstStartUtc: start, firstEndUtc: new Date('2024-01-02T00:00:00Z'),
      },
    }),
  };
}

function fixture(name, legacy = false) {
  name = `${name}-${runId}`;
  const group = `khatmas/${name}`;
  return {
    group,
    help: `${group}/helpRequests/c1_s0`,
    reading: `${group}/readings/c1_s0`,
    members: `${group}/members`,
    assignments: `${group}/assignments`,
    slots: `${group}/slots`,
    ready: allowed(commit(seed, ...Object.entries({
      [group]: groupData(owner, legacy),
      [`${group}/members/${owner}`]: member(0, 'admin'),
      [`${group}/members/${helper}`]: member(1),
      [`${group}/members/${second}`]: member(2),
      [`${group}/members/${standby}`]: member(-1, 'member', true),
      [`${group}/members/${stale}`]: member(4),
      [`${group}/slots/0`]: { uid: owner },
      [`${group}/slots/1`]: { uid: helper },
      [`${group}/slots/2`]: { uid: second },
      [`users/${stale}`]: profile,
      [`users/${helper}`]: profile,
      [`khatmas/${name}-other`]: groupData(outsider),
      [`khatmas/${name}-other/members/${outsider}`]: member(0, 'admin'),
      [`khatmas/${name}-other/slots/0`]: { uid: outsider },
    }).map(([path, data]) => write(path, data, 'seed')))),
  };
}

const helpData = {
  cycle: 1, juz: 1, requesterId: owner, status: 'open', claimerId: null, createdAt: serverTimestamp,
};
const readingData = { cycle: 1, slot: 0, juz: 1, uid: owner, doneAt: start, note: '' };
const claim = (path, claimerId) => write(path, { status: 'claimed', claimerId }, 'update');
const finish = (path, status) => write(path, { status }, 'update');

test('only active same-khatma members can get or query help requests', async () => {
  const { group, help, ready } = fixture('visibility');
  await ready;
  await allowed(commit(owner, write(help, helpData)));
  await allowed(read(helper, help));
  const results = await allowed(query(helper, group, 'helpRequests'));
  assert.equal(results.length, 1);
  assert.match(results[0].document.name, /helpRequests\/c1_s0$/);
  for (const actor of [undefined, 'non-member', outsider, standby, stale]) {
    await denied(read(actor, help));
    await denied(query(actor, group, 'helpRequests'));
  }
  await denied(read(outsider, group));
  await denied(read(outsider, `${group}/members/${owner}`));
  await denied(read(outsider, `${group}/slots/0`));
  await denied(read(outsider, `${group}/assignments/c1_s3`));
  await denied(read(outsider, `${group}/readings/c1_s0`));
  await denied(query(owner, '', 'helpRequests'));
});

test('the admin can transfer rights atomically to a seated member', async () => {
  const { group, members, ready } = fixture('succession');
  await ready;
  const transfer = (uid) => [
    write(group, { adminId: uid }, 'update'),
    write(`${members}/${owner}`, { role: 'member' }, 'update'),
    write(`${members}/${uid}`, { role: 'admin' }, 'update'),
  ];
  await allowed(commit(owner, write(group, { name: 'Updated' }, 'update')));
  await denied(commit(helper, ...transfer(helper)));
  await denied(commit(owner, ...transfer(helper).slice(0, 2)));
  await denied(commit(owner, transfer(helper)[2]));
  await denied(commit(owner, ...transfer(standby)));
  await denied(commit(owner, ...transfer(stale)));
  await denied(commit(owner, ...transfer(outsider)));
  await denied(commit(owner, ...transfer(helper), write(`${members}/${second}`, { role: 'admin' }, 'update')));
  await allowed(commit(owner, ...transfer(helper)));
  assert.equal((await allowed(read(owner, group))).fields.adminId.stringValue, helper);
  assert.equal((await allowed(read(owner, `${members}/${owner}`))).fields.role.stringValue, 'member');
  assert.equal((await allowed(read(owner, `${members}/${helper}`))).fields.role.stringValue, 'admin');
  await denied(commit(owner, write(group, { name: 'Former admin' }, 'update')));
  await allowed(commit(helper, write(group, { pinnedNote: 'New admin' }, 'update')));
  await denied(commit(helper, write(group, { maxMembers: 31 }, 'update')));
});

test('profiles and indexes are private, and group bootstrap is bound to four writes', async () => {
  const creator = `creator-${runId}`;
  const user = `users/${creator}`;
  const id = `bootstrap-${runId}`;
  const group = `khatmas/${id}`;
  const index = `${user}/memberships/${id}`;
  await denied(commit(outsider, write(user, profile)));
  await allowed(commit(creator, write(user, profile)));
  await allowed(read(creator, user));
  await allowed(commit(seed, write(`${user}/statsHistory/coverage`, { complete: true }, 'seed')));
  await allowed(read(creator, `${user}/statsHistory/coverage`));
  await denied(read(outsider, user));
  await denied(read(outsider, `${user}/statsHistory/coverage`));
  await denied(commit(creator, write(`${user}/statsHistory/coverage`, { complete: false }, 'update')));
  await allowed(read(creator, group), 404);
  const groupWrite = write(group, groupData(creator));
  const children = [
    write(`${group}/members/${creator}`, { ...member(0, 'admin'), displayName: profile.name }),
    write(`${group}/slots/0`, { uid: creator }),
    write(index, { role: 'admin', slot: 0 }),
  ];
  await denied(commit(creator, groupWrite));
  await denied(commit(creator, children[2]));
  await denied(commit(creator, write(group, { ...groupData(creator), gender: 'male' }), ...children));
  await allowed(commit(creator, groupWrite, ...children));
  await allowed(read(creator, group));
  await allowed(read(creator, index));
  await denied(read(outsider, index));
  await denied(commit(outsider, write(`${group}/members/${outsider}`, member(3))));
});

test('a seated member can claim and fulfill help only with the matching atomic reading', async () => {
  const { help, reading, ready } = fixture('fulfill');
  await ready;
  await denied(commit(helper, write(help, { ...helpData, requesterId: helper })));
  await denied(commit(owner, write(help, { ...helpData, createdAt: start })));
  await allowed(commit(owner, write(help, helpData)));
  await denied(commit(outsider, claim(help, outsider)));
  await denied(commit(standby, claim(help, standby)));
  await denied(commit(stale, claim(help, stale)));
  await denied(commit(owner, claim(help, owner)));
  await denied(commit(helper, claim(help, second)));
  await denied(commit(helper, write(help, { status: 'claimed', claimerId: helper, juz: 9 }, 'update')));
  await allowed(commit(helper, claim(help, helper)));
  await denied(commit(second, claim(help, second)));
  await denied(commit(helper, finish(help, 'fulfilled')));
  const substitute = write(reading, {
    ...readingData, readerUid: helper, substituteFor: owner, doneAt: serverTimestamp,
  });
  await denied(commit(helper, substitute));
  await denied(commit(second, substitute, finish(help, 'fulfilled')));
  await allowed(commit(helper, substitute, finish(help, 'fulfilled')));
  await allowed(read(second, reading));
  await denied(commit(owner, write(reading, { juz: 2 }, 'update')));
});

test('owner completion closes a claimed request, including the legacy key', async () => {
  for (const legacy of [false, true]) {
    const { group, help, reading, ready } = fixture(`cancel-${legacy}`, legacy);
    await ready;
    const completion = legacy
      ? write(`${group}/readings/1_${owner}`, { juz: 1, doneAt: start, note: '' })
      : write(reading, readingData);
    await allowed(commit(owner, write(help, helpData)));
    await allowed(commit(helper, claim(help, helper)));
    await denied(commit(owner, completion));
    await denied(commit(owner, finish(help, 'canceled')));
    await denied(commit(helper, completion, finish(help, 'canceled')));
    await allowed(commit(owner, completion, finish(help, 'canceled')));
    if (legacy) await denied(commit(owner, write(reading, readingData)));
  }
});

test('legacy help fulfillment writes the requester-keyed reading used by the app', async () => {
  const { group, help, reading, ready } = fixture('legacy-fulfill', true);
  await ready;
  await allowed(commit(owner, write(help, helpData)));
  await allowed(commit(helper, claim(help, helper)));
  const substitute = {
    ...readingData, readerUid: helper, substituteFor: owner, doneAt: serverTimestamp,
  };
  await denied(commit(helper, write(reading, substitute), finish(help, 'fulfilled')));
  const legacy = `${group}/readings/1_${owner}`;
  await allowed(commit(helper, write(legacy, substitute), finish(help, 'fulfilled')));
  await allowed(read(second, legacy));
  await denied(commit(owner, write(reading, readingData)));
});

test('one commit cannot create both reading keys or open help for its own new reading', async () => {
  const { group, help, reading, ready } = fixture('atomic-uniqueness', true);
  await ready;
  const legacy = write(`${group}/readings/1_${owner}`, { juz: 1, doneAt: start, note: '' });
  const canonical = write(reading, readingData);
  await denied(commit(owner, legacy, canonical));
  await denied(commit(owner, write(help, helpData), legacy));
  await denied(commit(owner, write(help, helpData), canonical));
  await allowed(commit(owner, legacy));
  await denied(commit(owner, write(help, helpData)));
});

test('seat and vacancy claims cannot overwrite ownership or forge readings', async () => {
  const { group, assignments, slots, ready } = fixture('vacancies');
  await ready;
  const vacancy = (slot) => ({ cycle: 1, slot, juz: slot + 1, uid: null, readerUid: null, status: 'شاغر' });
  await denied(commit(helper, write(`${slots}/3`, { uid: helper })));
  await denied(commit(helper, write(`${slots}/0`, { uid: helper }, 'update')));
  await denied(commit(stale, write(`${slots}/04`, { uid: stale })));
  await denied(commit(stale, write(`${slots}/4`, { uid: stale }),
    write(`${assignments}/c1_s4`, vacancy(4))));
  await allowed(commit(stale, write(`${slots}/4`, { uid: stale })));
  await denied(commit(helper, write(`${assignments}/c1_s4`, vacancy(4))));
  await denied(commit(helper, write(`${assignments}/c1_s3`, { ...vacancy(3), readerUid: helper })));
  const batchSlots = [3, 5, 6, 7, 8, 9, 10, 11];
  await allowed(commit(helper, ...batchSlots.map((slot) => write(`${assignments}/c1_s${slot}`, vacancy(slot)))));
  const explicitVacancies = [12, 13, 14, 15, 16, 17, 18, 19];
  await allowed(commit(seed, ...explicitVacancies.map((slot) => write(`${slots}/${slot}`, { uid: null }))));
  await allowed(commit(helper, ...explicitVacancies.map((slot) =>
    write(`${assignments}/c1_s${slot}`, vacancy(slot)))));
  const ref = `${assignments}/c1_s3`;
  const refReading = `${group}/readings/c1_s3`;
  const completion = write(refReading, { ...readingData, slot: 3, juz: 4, uid: null, readerUid: helper });
  await denied(commit(helper, completion));
  await denied(commit(outsider, write(ref, { readerUid: outsider }, 'update')));
  await denied(commit(helper, write(ref, { readerUid: helper, juz: 8 }, 'update')));
  await allowed(commit(helper, write(ref, { readerUid: helper }, 'update')));
  await denied(commit(second, write(ref, { readerUid: second }, 'update')));
  await denied(commit(second, completion));
  await allowed(commit(helper, completion));
  await denied(commit(owner, write(`${group}/readings/c1_s2`, { ...readingData, slot: 2, juz: 3 })));
  await denied(commit(owner, write(`${group}/readings/c1_s0`, { ...readingData, note: 'Private' })));
  const personal = `${group}/readings/c1_s0`;
  await denied(commit(owner, write(personal, { ...readingData, doneAt: new Date(Date.now() + 600_000) })));
  await allowed(commit(owner, write(personal, { ...readingData, doneAt: new Date(Date.now() + 30_000) })));
});
