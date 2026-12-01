---
bc-version: [all]
domain: events
keywords: [integration-event, on-before, on-after, extensibility, event-publisher, global-procedure, handled]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT OnBefore and OnAfter for every global procedure

## Description

Every global procedure in a CMFRT extension has a pair of events in the same object: `OnBefore<ProcedureName>` and `OnAfter<ProcedureName>`. Both events are local procedures. In a product app, a new pair is `[InternalEvent(false)]` unless it has a stated reason to be global (see `cmfrt-new-events-internal-by-default`). An existing `[IntegrationEvent(false, false)]` pair stays as it is.

The `OnBefore` event passes the key input variables of the procedure and a `var Handled: Boolean` parameter. After `OnBefore`, the procedure checks `Handled`. If a subscriber handled the operation, the procedure exits and does not run its body. The `OnAfter` event passes the key output variables, so that subscribers can react to the result.

## Best Practice

Declare both events at the time the global procedure is written, not as a later addition. Place the `OnBefore` call at the top of the procedure body before any logic, and the `OnAfter` call at the bottom after the last statement. Follow the naming convention `OnBefore<ProcedureName>` and `OnAfter<ProcedureName>` exactly so event consumers can locate publishers by convention.

See sample: [`cmfrt-onbefore-onafter-all-globals.good.al`](cmfrt-onbefore-onafter-all-globals.good.al).

## Anti Pattern

A global procedure without both `OnBefore` and `OnAfter` events. Also wrong: events that you add only when a downstream extension asks for an extension point. A global procedure with no event pair is a black box. Other code in the app and in permitted apps cannot add logic around it without an AL override, which is a breaking pattern. Adding events later is not a breaking change, but it causes extra changes and review cycles.

The inverse is also a violation: event declarations that nothing raises. An example is an `[InternalEvent]` or `[IntegrationEvent]` that no procedure calls. Another example is a wrapper procedure that no caller uses, such as a `[TryFunction]` insert wrapper. This is dead code. It shows an extension point that never fires. Call the event from the procedure that owns it, or delete the declaration and the code around it.

See sample: [`cmfrt-onbefore-onafter-all-globals.bad.al`](cmfrt-onbefore-onafter-all-globals.bad.al).
