public class Opty_Create {
   @InvocableMethod
    public static List<Id> create(List<Id> accId){
        Opportunity op=new Opportunity();
        op.Name='Testing';
        op.StageName='Prospecting';
        op.AccountId=accId[0];
        op.CloseDate=System.Today()+15;
        insert op;
        List<Id> myIds =new List<Id>{op.Id};
            return myIds;
    }
}