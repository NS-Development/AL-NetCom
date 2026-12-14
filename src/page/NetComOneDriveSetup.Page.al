page 50103 "NetCom OneDrive Setup"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = Card;
    SourceTable = "NetCom OneDrive Setup";
    Caption = 'NetCom OneDrive Setup';
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Azure Tenant ID"; Rec."Azure Tenant ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Azure Tenant ID';
                }
                field("Azure App Client ID"; Rec."Azure App Client ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Azure App Client ID';
                }
                field("Azure App Client Secret"; Rec."Azure App Client Secret")
                {
                    ApplicationArea = All;
                    ToolTip = 'Azure App Client Secret';
                }
                field("Authentication User"; Rec."Authentication User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Authentication User';
                }
            }
            group(InloadMasterData)
            {
                Caption = 'Inload Master Data';
                field("Inload MD Export Interval"; Rec."Inload MD Export Interval")
                {
                    ApplicationArea = All;
                    ToolTip = 'Inload Master Data Export Interval';
                }
                field("Inload MD Export"; Rec."Inload MD Export")
                {
                    ApplicationArea = All;
                    ToolTip = 'Inload Master Data Export';
                }
                field("Inload MD Latest Export"; Rec."Inload MD Latest Export")
                {
                    ApplicationArea = All;
                    ToolTip = 'Inload Master Data Latest Export';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ExportMasterData)
            {
                ApplicationArea = All;
                Caption = 'Export Master Data';
                ToolTip = 'Export Master Data';
                Image = Export;
                trigger OnAction()
                var
                    NetComInloadService: Codeunit "NetCom Inload Service";
                begin
                    NetComInloadService.ExportMasterDataFile(true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}