---
bc-version: [all]
domain: patterns
keywords: [rename, onrename, onbeforerename, onafterrename, xrec, primary-key, insert, delete, tablerelation, linked-record]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT reacts to a key change in the rename triggers

## Description

A user can change the primary key of a record. The platform then calls `OnRename`, and an extension can subscribe to `OnBeforeRenameEvent` and `OnAfterRenameEvent`. In these triggers `xRec` holds the old key and `Rec` holds the new key. A field with a `TableRelation` to the renamed table gets the new value from the platform.

In PR 15358 (ZI_CMFRT_ArchiSnapper) the code handled a renamed record with an `Insert` of a new record and a `Delete` of the old record. Frank wrote: "dit snap ik niet ... eerst nen insert en dan een delete ... WEG ERMEE". The developer removed the insert and the delete and split the logic over the `OnBeforeRename` and `OnAfterRename` triggers.

An `Insert` followed by a `Delete` is not a rename. It runs the insert and delete triggers and their subscribers. It loses the fields that the copy does not set, and it breaks the links that other tables hold to the old record.

This article overrides no Microsoft or Community article. It agrees with `microsoft/knowledge/data-modeling/xrec-is-a-before-image-only-in-some-triggers` and with `microsoft/knowledge/data-modeling/validate-table-relation-false-suppresses-rename-propagation`.

## Best Practice

- Give a field that refers to another record a `TableRelation`. The platform then changes the field when the other record gets a new key.
- When more work is necessary, do it in the rename trigger or in a subscriber to `OnBeforeRenameEvent` or `OnAfterRenameEvent`. Read the old key from `xRec`.
- Change the key of an own linked record with `Rename`, not with `Insert` and `Delete`.

See sample: [`cmfrt-rename-via-rename-triggers.good.al`](cmfrt-rename-via-rename-triggers.good.al).

## Anti Pattern

- An `Insert` of a copy with the new key and a `Delete` of the old record, to follow a key change.
- Code that finds the old key in another way than through `xRec` in a rename trigger.

See sample: [`cmfrt-rename-via-rename-triggers.bad.al`](cmfrt-rename-via-rename-triggers.bad.al).
