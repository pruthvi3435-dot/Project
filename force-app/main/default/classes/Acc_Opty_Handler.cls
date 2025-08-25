public class Acc_Opty_Handler {
    public static void create(List<Account> accounts){
        List<Opportunity> optylist=new List<Opportunity>();
        for(Account a:accounts){
            if(a.Rating=='Hot'){
            Opportunity op=new Opportunity();
            op.Name=a.Name;
            op.StageName='Prospecting';
            op.CloseDate=System.Today()+15;
            op.Type='New Customer';
            op.AccountId=a.Id;
            optylist.add(op);
        }
        }
        insert optylist;
    }
}