pageextension 55310 "CMFRT LI Dimension Values" extends "Dimension Values"
{
    layout
    {
        addlast(Control1)
        {
            field("CMFRT LI Cost Center Batch"; Rec."CMFRT LI Cost Center Batch")
            {
                ApplicationArea = CMFRTLIApplicationArea;
                ToolTip = 'Specifies the job journal batch that gets the project registrations of this cost center.';
            }
        }
    }
}
