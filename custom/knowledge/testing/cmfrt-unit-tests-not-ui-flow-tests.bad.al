// A new flow test: it does the steps of a user on the Sales Order page and
// checks the posted result. It is slow, AL Runner cannot run it, and any page
// change breaks it. The flow belongs to page scripting by the SAs.
codeunit 2045713 "CMFRT BA Price Check Test"
{
    Subtype = Test;
    TestPermissions = Disabled;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes,MessageHandler')]
    procedure CMFRTBAPostOrderWithPriceCheck()
    var
        Assert: Codeunit Assert;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        LibrarySales: Codeunit "Library - Sales";
        SalesOrder: TestPage "Sales Order";
        CustomerNo: Code[20];
    begin
        // [TESTNBR] 00412
        // [ISSUENBR] P2103508-35
        // [SCENARIO] A user posts a sales order and the price check passes
        // [GIVEN] A customer and an item
        CustomerNo := LibrarySales.CreateCustomerNo();

        // [WHEN] The user creates and posts a sales order on the page
        SalesOrder.OpenNew();
        SalesOrder."Sell-to Customer No.".SetValue(CustomerNo);
        SalesOrder.SalesLines.Type.SetValue('Item');
        SalesOrder.SalesLines."No.".SetValue(LibrarySales.CreateItemNo());
        SalesOrder.SalesLines.Quantity.SetValue(1);
        SalesOrder.SalesLines."Unit Price".SetValue(10);
        SalesOrder.Post.Invoke();

        // [THEN] A posted invoice exists for the customer
        SalesInvoiceHeader.SetRange("Sell-to Customer No.", CustomerNo);
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);
    end;

    [ConfirmHandler]
    procedure ConfirmHandlerYes(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
    end;
}
