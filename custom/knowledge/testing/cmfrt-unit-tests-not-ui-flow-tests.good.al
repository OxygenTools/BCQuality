codeunit 2045713 "CMFRT BA Price Check Test"
{
    Subtype = Test;
    TestPermissions = Disabled;

    [Test]
    procedure CMFRTBANegativePriceRaisesError()
    var
        Assert: Codeunit Assert;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LibrarySales: Codeunit "Library - Sales";
        PriceCheckMeth: Codeunit "CMFRT BA Price Check Meth";
    begin
        // [TESTNBR] 00412
        // [ISSUENBR] P2103508-35
        // [SCENARIO] A sales line with a negative unit price fails the price check
        // [GIVEN] A sales order line with a negative unit price
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, LibrarySales.CreateCustomerNo());
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, LibrarySales.CreateItemNo(), 1);
        SalesLine.Validate("Unit Price", -1);

        // [WHEN] The price check runs
        asserterror PriceCheckMeth.CMFRTBACheckUnitPrice(SalesLine);

        // [THEN] The check stops with the negative-price error
        Assert.ExpectedError(StrSubstNo('The unit price on line %1 cannot be negative.', SalesLine."Line No."));
        Assert.ExpectedErrorCode('Dialog');
    end;
}
