query 50100 QueryItem
{
    APIGroup = 'GianniGroup';
    APIPublisher = 'Gianni';
    APIVersion = 'v1.0';
    EntityName = 'Item';
    EntitySetName = 'Items';
    QueryType = API;

    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(item; Item)
        {
            column(no; "No.")
            {
            }
            column(description; Description)
            {
            }
            column(price; "Unit Price")
            {
            }
            column(inventory; "Inventory")
            {
            }
            column(cost; "Unit Cost")
            {
            }
        }
        }


    trigger OnBeforeOpen()
    begin

    end;
}
