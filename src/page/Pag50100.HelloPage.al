page 50100 HelloPage
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    Caption = 'Hello Page';


    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        HelleMessage: Label 'Hello world from Gianni', Comment = 'Hello message';
        Item: Record Item;
    begin

        Message(HelleMessage);
    end;

}