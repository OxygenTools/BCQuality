codeunit 2045712 "CMFRT BA Price Check Meth"
{
    procedure CMFRTBACheckUnitPrice(var SalesLine: Record "Sales Line")
    var
        IsHandled: Boolean;
    begin
        OnBeforeCMFRTBACheckUnitPrice(SalesLine, IsHandled);
        DoCMFRTBACheckUnitPrice(SalesLine, IsHandled);
        OnAfterCMFRTBACheckUnitPrice(SalesLine);
    end;

    local procedure DoCMFRTBACheckUnitPrice(var SalesLine: Record "Sales Line"; IsHandled: Boolean)
    var
        NegativePriceErr: Label 'The unit price on line %1 cannot be negative.', Comment = '%1 = Line No.';
    begin
        if IsHandled then
            exit;
        if SalesLine."Unit Price" < 0 then
            Error(NegativePriceErr, SalesLine."Line No.");
    end;

    [InternalEvent(false)]
    local procedure OnBeforeCMFRTBACheckUnitPrice(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [InternalEvent(false)]
    local procedure OnAfterCMFRTBACheckUnitPrice(var SalesLine: Record "Sales Line")
    begin
    end;
}
