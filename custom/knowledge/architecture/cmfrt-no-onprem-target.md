---
bc-version: [all]
domain: architecture
keywords: [app-json, target, onprem, cloud, saas, test-app, manifest, compile, scope-onprem]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT apps and test apps never target OnPrem

## Description

CMFRT apps run on Business Central online. The `target` property in `app.json` decides which platform features the compiler allows. With `"target": "OnPrem"` the compiler allows code that does not run online, for example .NET interop and methods with `Scope = OnPrem`. A test app with this target can test code paths that do not exist online. The build then passes, but the result does not prove that the app works online.

In PR 15363 (ZI_CMFRT_ClimapulseV2) the test `app.json` got `"target": "OnPrem"`. Frank wrote: "No way we go ONPrem !!". The developer removed the target. In PR 15439 of the same repo Frank found the same line again and wrote: "noWay".

This article overrides no Microsoft or Community article. `custom/knowledge/testing/cmfrt-test-app-declare-library-dependencies` covers the `dependencies` of a test app. This article covers its `target`.

## Best Practice

- Leave out the `target` property, or set it to `Cloud`, in the `app.json` of every CMFRT app and its test app.
- When a test does not compile without `OnPrem`, change the test. Do not change the target. Test the logic through a codeunit procedure, or use a mock of the cloud API.
- When a ticket truly needs an on-premises feature, stop and ask the reviewer before you change the target.

See sample: [`cmfrt-no-onprem-target.good.json`](cmfrt-no-onprem-target.good.json).

## Anti Pattern

- `"target": "OnPrem"` in the `app.json` of a CMFRT app or a CMFRT test app.
- A change of the target in a pull request that does not explain why.

See sample: [`cmfrt-no-onprem-target.bad.json`](cmfrt-no-onprem-target.bad.json).
