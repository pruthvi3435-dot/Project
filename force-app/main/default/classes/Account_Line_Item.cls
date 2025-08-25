public class Account_Line_Item {
    public Acc_Wrapper accWrap {set;get;}
    public Account_Line_Item(){
        accWrap =new Acc_Wrapper();
    }
    public PageReference create(){
        PageReference p;
        Savepoint sp=Database.setSavepoint();
        try{
            Account acc=new Account();
            acc.Name=accWrap.company;
            acc.Industry=accWrap.industry;
            acc.Phone=accWrap.phone;
                insert acc;
            Contact con=new Contact();
            con.lastName=accWrap.lastName;
                con.FirstName=accWrap.firstName;
                con.Phone=accWrap.phone;           
                con.Email=accWrap.email;
                con.AccountId=acc.id;
            insert con;
            Opportunity op=new Opportunity();
            op.Name=accWrap.company+'_';
            op.StageName='Prospecting';
            op.closeDate=System.today()+15;
            op.AccountId=acc.id;
            insert op;
            p=new PageReference('/'+acc.Id);
        }
        catch(Exception e){
            Database.rollback(sp);
            Apexpages.Message msg= new Apexpages.Message(Apexpages.Severity.Error,e.getMessage());
            Apexpages.addMessage(msg);
        }
        return p;
    }
}