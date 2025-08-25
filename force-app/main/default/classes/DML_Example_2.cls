public class DML_Example_2 {
    public Account acc{set;get;}
    public Contact con {set;get;}
    public Opportunity opty {set;get;}
    public DML_Example_2(){
        acc=new Account();
        con=new Contact();
        opty=new Opportunity();
    }
    public PageReference create(){
      insert acc;
        con.AccountId=acc.Id;
        insert con;
        opty.AccountId=acc.Id;
        insert opty;
        PageReference p=new PageReference('/'+acc.Id);
        return p;
    }
    public void cancel(){
        acc=new Account();
        con=new Contact();
        opty=new Opportunity();
    }
}