"""Publish account-scoped statistics history using Firestore Admin credentials."""

import argparse
import hashlib
import json
from datetime import datetime, timedelta
from pathlib import Path


CYCLE_DAYS = {"daily": 1, "weekly": 7, "monthly": 30}


def document_id(*parts):
    return hashlib.sha256(json.dumps(parts).encode()).hexdigest()


def valid_id(value):
    return isinstance(value, str) and bool(value) and "/" not in value


def reading_metadata(doc_id, data, group):
    legacy_cycle, separator, legacy_uid = doc_id.partition("_")
    uid = data.get("readerUid", legacy_uid if separator else None)
    if "cycle" in data:
        cycle = data["cycle"]
    else:
        cycle = int(legacy_cycle) if legacy_cycle.isdecimal() else 0
    done_at = data.get("doneAt")
    substitute = data.get("substituteFor")
    if (
        not valid_id(uid)
        or type(cycle) is not int
        or cycle < 1
        or not isinstance(done_at, datetime)
        or (substitute is not None and not valid_id(substitute))
    ):
        return None

    record = {"kind": "reading", "cycle": cycle, "readingId": doc_id, "doneAt": done_at}
    if substitute:
        record["substituteFor"] = substitute
    deadline = data.get("deadline")
    if not isinstance(deadline, datetime):
        days = CYCLE_DAYS.get(group.get("type"))
        start = group.get("startDate")
        if days and isinstance(start, datetime):
            deadline = start + timedelta(days=days * cycle)
    if isinstance(deadline, datetime):
        record["deadline"] = deadline
    return uid, record


def assignment_records(path):
    if path is None:
        return [], set()
    payload = json.loads(path.read_text(encoding="utf-8"))
    complete = set(payload.get("completeAccounts", []))
    if any(not valid_id(uid) for uid in complete):
        raise ValueError("Invalid account in completeAccounts")
    records = []
    for row in payload["assignments"]:
        uid, group, cycle = row["uid"], row["khatmaId"], row["cycle"]
        substitute = row.get("substituteFor")
        deadline = datetime.fromisoformat(row["deadline"])
        if (
            not valid_id(uid) or not valid_id(group) or type(cycle) is not int
            or cycle < 1 or deadline.utcoffset() is None
            or (substitute is not None and not valid_id(substitute))
        ):
            raise ValueError("Invalid assignment")
        record = {"kind": "assignment", "khatmaId": group, "cycle": cycle, "deadline": deadline}
        if substitute:
            record["substituteFor"] = substitute
        records.append((uid, document_id("assignment", group, cycle, substitute), record))
    return records, complete


def publish(db, assignments, complete, apply):
    groups = {}
    batch = db.batch()
    size = 0
    count = 0
    invalid = 0

    def stage(uid, doc_id, data):
        nonlocal batch, size, count
        count += 1
        if not apply:
            return
        ref = db.collection("users").document(uid).collection("statsHistory").document(doc_id)
        batch.set(ref, data)
        size += 1
        if size == 400:
            batch.commit()
            batch, size = db.batch(), 0

    for doc in db.collection_group("readings").stream():
        path = doc.reference.path.split("/")
        if len(path) != 4 or path[0] != "khatmas":
            continue
        group_id = path[1]
        if group_id not in groups:
            groups[group_id] = doc.reference.parent.parent.get().to_dict() or {}
        parsed = reading_metadata(doc.id, doc.to_dict(), groups[group_id])
        if parsed is None:
            invalid += 1
            continue
        uid, record = parsed
        record["khatmaId"] = group_id
        stage(uid, document_id("reading", group_id, doc.id), record)

    for uid, doc_id, assignment in assignments:
        stage(uid, doc_id, assignment)
    if size:
        batch.commit()
        batch, size = db.batch(), 0
    if not invalid:
        for uid in sorted(complete):
            stage(uid, "coverage", {"complete": True})
        if size:
            batch.commit()
    print(f"{'Published' if apply else 'Found'} {count} history documents. Skipped {invalid} malformed readings.")
    if invalid and complete:
        raise SystemExit("Coverage was not published. Resolve malformed readings before retrying.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", required=True, help="Firestore project ID")
    parser.add_argument("--assignments", type=Path, help="Trusted assignment ledger JSON")
    parser.add_argument("--apply", action="store_true", help="Write history documents")
    args = parser.parse_args()
    assignments, complete = assignment_records(args.assignments)

    from google.cloud import firestore

    publish(firestore.Client(project=args.project), assignments, complete, args.apply)


if __name__ == "__main__":
    main()
