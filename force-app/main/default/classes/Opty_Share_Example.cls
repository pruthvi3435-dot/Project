public class Opty_Share_Example {
    public static void shareRecord(List<Opportunity> optyList){
        List<OpportunityShare> share=new List<OpportunityShare>();
        for(Opportunity op:optyList){
            if(op.StageName=='Closed Won'){
                OpportunityShare os=new OpportunityShare();
                os.OpportunityId=op.Id;
                os.UserOrGroupId=op.Manager__c;
                os.OpportunityAccessLevel='Read';
                os.RowCause='Manual';
                share.add(os);
            }       
        }
        insert share;
    }
}