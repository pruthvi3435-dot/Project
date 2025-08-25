public class Process_Builder_Example {
    @InvocableMethod(label='CallMe')
    public static void invoke(List<Id> oId){
        List<Opportunity> optyList=[select Id,OwnerId from Opportunity where OwnerId in: oId];
        for(Opportunity op: optyList){
            op.CloseDate=System.Today()+15;
            op.Type='Wls Customer';
        }
        update optyList;
        
    }
    
        
    
}