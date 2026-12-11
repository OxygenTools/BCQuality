codeunit 2045690 "CMFRT ASI Contact Sync"
{
    [EventSubscriber(ObjectType::Table, Database::Contact, OnAfterRenameEvent, '', false, false)]
    local procedure CMFRTASIOnAfterRenameContact(var Rec: Record Contact; var xRec: Record Contact; RunTrigger: Boolean)
    var
        ContactLink: Record "CMFRT ASI Contact Link";
    begin
        if Rec.IsTemporary() then
            exit;

        if not ContactLink.Get(xRec."No.") then
            exit;

        ContactLink.Rename(Rec."No.");
    end;
}
