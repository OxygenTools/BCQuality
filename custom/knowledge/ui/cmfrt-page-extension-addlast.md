---
bc-version: [all]
domain: ui
keywords: [page-extension, addlast, addfirst, addafter, addbefore, anchor, layout, control, repeater, field-placement]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT page extensions add controls with addlast

## Description

A page extension places a new control with `addfirst`, `addlast`, `addafter` or `addbefore`. With `addafter` and `addbefore` the extension depends on one control of the base page. When Microsoft renames, moves or removes that control, the extension does not compile, or the control moves to another place. `addlast` and `addfirst` depend only on the group or the repeater, which changes less often.

In PR 15460 (ZC_CMFRT_Lippens) a page extension of the Dimension Values page placed a new field next to one control of the repeater. The reviewer wrote: "adlast lijkt me beter". The developer changed the placement to `addlast(Control1)`.

This article overrides no Microsoft article. It agrees with `community/knowledge/appsource/place-page-extension-actions-with-addfirst-or-addlast`, which gives the same rule for actions. This article adds the rule for fields, parts and groups in the layout.

## Best Practice

- Add new fields, parts and groups with `addlast` on the group or the repeater. Use `addfirst` when the control must be at the start.
- Use `addafter` or `addbefore` only when the ticket asks for a position next to a specific control. Put a comment above the anchor that names the reason.

See sample: [`cmfrt-page-extension-addlast.good.al`](cmfrt-page-extension-addlast.good.al).

## Anti Pattern

- `addafter` or `addbefore` on a standard control when the ticket does not ask for that position.
- Several `addafter` blocks in one page extension that each depend on a different standard control.

See sample: [`cmfrt-page-extension-addlast.bad.al`](cmfrt-page-extension-addlast.bad.al).
