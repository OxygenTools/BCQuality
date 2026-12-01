---
bc-version: [all]
domain: testing
keywords: [unit-test, testpage, ui-test, flow-test, workflow-test, page-scripting, test-app, al-runner, editable, visible]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT test apps hold unit tests, not UI flow tests

## Description

A UI flow test uses `TestPage` to do the steps of a user. It opens a page, fills fields one by one, and invokes actions such as Post or Release. Then it checks the end result. These tests are slow, and AL Runner cannot run most of them. A small, unrelated page change breaks them, so they cost a lot of maintenance. They also test the business flow, and the SAs and consultants own the business flow, not the developers.

The weekly dev check-in of 1 December 2026 decided this for product apps and customer apps:

- Developers write unit tests. A unit test calls one procedure directly and checks that it does what the design says. If a later change alters that behavior, the test fails.
- The SAs and consultants validate functional flows with page scripting and recordings in the Business Central client. Acceptance scenarios from the Jira ticket skill can become page scripts. Attach them to the PR or the Jira ticket.

A `TestPage` check of the state of one field is a unit test, not a flow test. Examples are `Editable`, `Visible` and `Enabled` (see `microsoft/knowledge/testing/use-testpage-editable-to-verify-field-editability.md` and `microsoft/knowledge/testing/use-testpage-visible-enabled-to-verify-field-ui-state.md`).

## Best Practice

Test the codeunit procedure that holds the logic. Prepare the records in `[GIVEN]`, call the procedure in `[WHEN]`, and assert the result in `[THEN]`. Use `TestPage` only to open a page on a prepared record and check the `Editable`, `Visible` or `Enabled` state of a field. Put these field checks in a separate test codeunit, not next to the logic tests (see `microsoft/knowledge/testing/ui-test-codeunit-naming.md`).

When the procedure under test calls `Confirm`, `Message` or a modal page, add the handler. `microsoft/knowledge/testing/ui-handlers-in-tests.md` still applies to it. The handler is there because the logic calls UI, not because the test drives a page.

When the logic you must test sits in a page trigger or an action trigger, move it into a codeunit procedure. Then test that procedure. A page trigger keeps one call to the procedure.

The rule applies to new tests. An existing flow test stays until a separate task replaces it. Do not report it as a pre-existing violation through `cmfrt-remediate-on-touch`.

See sample: [`cmfrt-unit-tests-not-ui-flow-tests.good.al`](cmfrt-unit-tests-not-ui-flow-tests.good.al).

## Anti Pattern

A new `[Test]` procedure that drives a business flow through `TestPage`. The test sets page fields with `SetValue`, invokes a page action with `Invoke`, or does both. One `Invoke` is enough, for example a test that opens an order and invokes Post. Often the test also lists `ConfirmHandler` and `MessageHandler` only to get through the dialogs of the flow. The test checks the posted result, not the behavior of one procedure.

A unit test that is not possible because the logic sits only in a page trigger. Move the logic into a codeunit. Do not write a flow test to reach it.

See sample: [`cmfrt-unit-tests-not-ui-flow-tests.bad.al`](cmfrt-unit-tests-not-ui-flow-tests.bad.al).
