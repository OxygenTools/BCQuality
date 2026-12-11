codeunit 55210 "CMFRT ELX Blanket Call Off"
{
    procedure CMFRTELXQtyToCallOff(BlanketLine: Record "Purchase Line"): Decimal
    var
        OrderLine: Record "Purchase Line";
        QtyOnOrders: Decimal;
    begin
        // The order lines can use another unit of measure than the blanket line.
        OrderLine.SetRange("Document Type", OrderLine."Document Type"::Order);
        OrderLine.SetRange("Blanket Order No.", BlanketLine."Document No.");
        OrderLine.SetRange("Blanket Order Line No.", BlanketLine."Line No.");
        OrderLine.SetLoadFields("Outstanding Quantity");
        if OrderLine.FindSet() then
            repeat
                QtyOnOrders += OrderLine."Outstanding Quantity";
            until OrderLine.Next() = 0;

        exit(BlanketLine.Quantity - BlanketLine."Quantity Received" - QtyOnOrders);
    end;
}
