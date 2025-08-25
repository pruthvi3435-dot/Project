public class ProdWrapper {
    public String name {set;get;}
    public Integer quantity {set;get;}
    public Decimal amount {set;get;}
    public Decimal total {set;get;} 
    //this is very frequently used requirement EX: in invoices,orders,contract
}