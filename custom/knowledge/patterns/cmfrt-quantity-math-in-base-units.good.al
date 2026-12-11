codeunit 55210 "CMFRT ELX Blanket Call Off"
{
    procedure CMFRTELXQtyToCallOffBase(BlanketLine: Record "Purchase Line"): Decimal
    var
        OrderLine: Record "Purchase Line";
        QtyOnOrdersBase: Decimal;
    begin
        // All values are in the base unit of the item, so the lines can use different units.
        OrderLine.SetRange("Document Type", OrderLine."Document Type"::Order);
        OrderLine.SetRange("Blanket Order No.", BlanketLine."Document No.");
        OrderLine.SetRange("Blanket Order Line No.", BlanketLine."Line No.");
        OrderLine.SetLoadFields("Outstanding Qty. (Base)");
        if OrderLine.FindSet() then
            repeat
                QtyOnOrdersBase += OrderLine."Outstanding Qty. (Base)";
            until OrderLine.Next() = 0;

        exit(BlanketLine."Quantity (Base)" - BlanketLine."Qty. Received (Base)" - QtyOnOrdersBase);
    end;
}
