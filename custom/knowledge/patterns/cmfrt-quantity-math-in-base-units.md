---
bc-version: [all]
domain: patterns
keywords: [quantity, quantity-base, unit-of-measure, base-unit, qty-per-unit-of-measure, blanket-order, call-off, outstanding-quantity, qty-received, conversion]
technologies: [al]
countries: [w1]
application-area: [all]
---

# CMFRT quantity calculations across lines use base units

## Description

Two document lines can use different units of measure. The `Quantity` of one line and the `Quantity` of another line are then in different units. A sum or a difference of these values has no meaning. The `(Base)` fields hold the same quantity in the base unit of the item. Code that adds or subtracts quantities of more than one line must use the `(Base)` fields.

In PR 15357 (ZC_CMFRT_Eluxa) the blanket call-off codeunit calculated the quantity to call off from the quantities in the unit of measure of each line. The reviewer wrote: "ik denk dat we hier problemen gaan hebben met de verschillende eenheden, waarom niet overal de base eenheden gebruiken". The developer changed the calculation and the page column to `Quantity (Base)`, `Qty. Received (Base)` and the outstanding base quantity of the linked order lines. The conversion and the rounding in the code were then not necessary.

This article overrides no Microsoft or Community article. It agrees with `microsoft/knowledge/scm/derive-base-quantities-through-the-line-unit-of-measure`, which tells how to get a base quantity from a line quantity. This article adds when to use the base quantity.

## Best Practice

- Use the `(Base)` fields when the code adds, subtracts or compares quantities of more than one line, document or ledger entry. Examples are `Quantity (Base)`, `Outstanding Qty. (Base)`, `Qty. Received (Base)` and `Qty. Shipped (Base)`.
- Keep the result in base units. Do not convert the result back to the unit of one line, unless the ticket asks for it.
- When the code must show a quantity in the unit of a line, convert one value through the `Qty. per Unit of Measure` of that line. Follow the Microsoft article for the conversion.
- Put `(Base)` in the caption of a field or column that shows a base quantity.

See sample: [`cmfrt-quantity-math-in-base-units.good.al`](cmfrt-quantity-math-in-base-units.good.al).

## Anti Pattern

- A sum or a difference of `Quantity`, `Outstanding Quantity` or `Quantity Received` of lines that can have a different unit of measure.
- Own conversion code with `Qty. per Unit of Measure` and `Round` to repair such a sum.
- A field that holds a base quantity without `(Base)` in its caption.

See sample: [`cmfrt-quantity-math-in-base-units.bad.al`](cmfrt-quantity-math-in-base-units.bad.al).
