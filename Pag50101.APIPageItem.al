page 50101 APIPageItem
{
    APIGroup = 'GianniGroup';
    APIPublisher = 'Gianni';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'apiPageItem';
    DelayedInsert = true;
    EntityName = 'Item';
    EntitySetName = 'Items';
    PageType = API;
    SourceTable = Item;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
            }
        }
    }
}
