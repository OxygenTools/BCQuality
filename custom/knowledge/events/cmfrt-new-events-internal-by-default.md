---
bc-version: [all]
domain: events
keywords: [internal-event, integration-event, integration-event-false-false, on-before, on-after, is-handled, event-publisher, internalsvisibleto, appsourcecop]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT new events are internal by default

## Description

Each event that a CMFRT product app publishes is part of its public surface. When a customer or partner extension subscribes to an `[IntegrationEvent]`, Astena cannot change or remove that event without a breaking change. Most CMFRT events exist for Astena's own adjustments, not for customers. All existing product events are `[IntegrationEvent]` because the first events had no internal option. The weekly dev check-in of 1 December 2026 decided that new events are internal unless there is a specific reason to make them global. Procedures follow the same principle: expose only what the goal needs.

An `[InternalEvent]` accepts subscribers only from its own app and from the apps in the `internalsVisibleTo` list of its `app.json`. The `local` access modifier on an `[IntegrationEvent]` publisher does not do this. A `local` publisher cannot be raised from other objects, but any extension can still subscribe to it.

The rule applies to product apps: `app.json` has `"publisher": "Astena"` and a `"name"` that starts with `CMFRT `. Customer apps are out of scope.

## Best Practice

Declare each new event publisher with `[InternalEvent(false)]`. Use `[InternalEvent(true)]` only when subscribers need the sender. `InternalEvent` has no `GlobalVarAccess` argument. This applies to every new publisher, including the `OnBefore`/`OnAfter` pair that `cmfrt-onbefore-onafter-all-globals` requires on a global procedure.

When another CMFRT app in the chain must subscribe, add that app to the `internalsVisibleTo` list of the publishing app. Do not make the event global for this purpose. `internalsVisibleTo` controls the API surface only. It is not a security boundary (AppSourceCop AS0081).

Use `[IntegrationEvent(false, false)]` only when customer or partner extensions must subscribe, and the design accepts that contract. Put a comment directly above the attribute that starts with `// Global:` and gives the reason, for example `// Global: customers add their own price checks here (P2103508-35)`. A reviewer must be able to find the reason without the design document.

You can change an internal event to an integration event later without a breaking change (AppSourceCop AS0020). Start internal when you are not sure.

Do not change an existing `[IntegrationEvent]` to `[InternalEvent]` in place. AS0020 blocks this, and it breaks every subscriber. Existing events change only through a planned migration. First, use telemetry to find which events extensions subscribe to, and who subscribes. Then add a new internal event, mark the old event obsolete as `cmfrt-never-delete-always-obsolete` describes, and remove it in a later release. An existing global event is not a violation of this rule. `cmfrt-remediate-on-touch` does not apply to it.

See sample: [`cmfrt-new-events-internal-by-default.good.al`](cmfrt-new-events-internal-by-default.good.al).

## Anti Pattern

A new `[IntegrationEvent]` or `[BusinessEvent]` in a CMFRT product app without a `// Global:` reason directly above it. A `local` modifier does not fix it, because external subscribers can still subscribe.

A global event added only so that another CMFRT app can subscribe. Use `internalsVisibleTo` for that.

A change of an existing, released `[IntegrationEvent]` to `[InternalEvent]` in one step. It breaks the subscribers of the event, and AppSourceCop rejects the change.

See sample: [`cmfrt-new-events-internal-by-default.bad.al`](cmfrt-new-events-internal-by-default.bad.al).
