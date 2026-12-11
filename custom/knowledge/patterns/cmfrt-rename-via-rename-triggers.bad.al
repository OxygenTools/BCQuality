codeunit 2045690 "CMFRT ASI Contact Sync"
{
    procedure CMFRTASIMoveContactLink(OldContactNo: Code[20]; NewContactNo: Code[20])
    var
        OldLink: Record "CMFRT ASI Contact Link";
        NewLink: Record "CMFRT ASI Contact Link";
    begin
        if not OldLink.Get(OldContactNo) then
            exit;

        NewLink := OldLink;
        NewLink."Contact No." := NewContactNo;
        NewLink.Insert(true);
        OldLink.Delete(true);
    end;
}
