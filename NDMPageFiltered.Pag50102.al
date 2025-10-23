page 50102 PageFiltered
{
    ApplicationArea = All;
    Caption = 'PageFiltered';
    PageType = List;
    SourceTable = Item;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    ToolTip = 'Specifies if the item should be included in the calculation of an invoice discount on documents where the item is traded.';
                }
                field("Allow Online Adjustment"; Rec."Allow Online Adjustment")
                {
                    ToolTip = 'Specifies the value of the Allow Online Adjustment field.', Comment = '%';
                }
                field("Alternative Item No."; Rec."Alternative Item No.")
                {
                    ToolTip = 'Specifies the value of the Alternative Item No. field.', Comment = '%';
                }
                field("Application Wksh. User ID"; Rec."Application Wksh. User ID")
                {
                    ToolTip = 'Specifies the ID of a user who is working in the Application Worksheet window.';
                }
                field("Assembly BOM"; Rec."Assembly BOM")
                {
                    ToolTip = 'Specifies if the item is an assembly BOM.';
                }
                field("Assembly Policy"; Rec."Assembly Policy")
                {
                    ToolTip = 'Specifies which default order flow is used to supply this assembly item.';
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies if the item card represents a physical inventory unit (Inventory), a labor time unit (Service), or a physical unit that is not tracked in inventory (Non-Inventory).';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("filtra la lista con rec")
            {
                trigger OnAction()
                var
                    ItemRec: Record Item;
                begin
                    Rec.SetRange("Type", ItemRec.Type::Inventory);//setrange e' piu veloce di setfilter
                end;
            }
            action("filtra la lista con rec ma set filter")
            {
                trigger OnAction()
                begin
                    Rec.SetFilter("Type", '%1', Rec.Type::Inventory); // Usa SetFilter per impostare il filtro
                    CurrPage.Update(); // Aggiorna la pagina per riflettere il filtro
                end;
            }

            action("rimuovi il filtro")
            {
                trigger OnAction()
                begin
                    Clear(Rec);
                end;
            }
            action("filtra solo il primo record trovato")
            {
                trigger OnAction()
                begin
                    Rec.SetRange("Type", Rec.Type::Inventory); // Applica il filtro sul campo "Type"
                    if Rec.FindFirst() then begin
                        Rec.SetRange("No.", Rec."No."); // Filtra ulteriormente per mostrare solo il primo record trovato
                        CurrPage.Update(); // Aggiorna la pagina per riflettere il filtro
                        Message('Primo record trovato: %1 - %2', Rec."No.", Rec.Description);
                    end else begin
                        Message('Nessun record trovato con questo filtro');
                    end;
                end;
            }
            action("Get per modifica specifico record")
            {
                trigger OnAction()
                var
                    ItemRec: Record Item;
                begin
                    if ItemRec.Get(1001) then begin
                        ItemRec."Blocked" := true; // Blocca l'elemento
                        ItemRec.Modify();
                        Message('l''elemento numero %1 è stato bloccato', ItemRec."No.");
                    end else begin
                        Message('Non esiste nessun elemnto');
                    end;
                end;
            }
            action("Lancia la Hello Page")
            {
                RunObject = Page HelloPage;

            }
        }

    }

}



