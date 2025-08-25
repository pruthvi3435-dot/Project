public class Account_Trigger_Handler2 {
    public static void beforeinsert(List<Opportunity> optylist){
        Set<id> accIds= new Set<id>();
        for(Opportunity op: optylist){
            if(op.AccountId!=null){
                accIds.add(op.AccountId);
            }
        }
        List<Account> accounts=[select id,Name,(select id from Opportunities) from Account where Id in:accIds];
        Map<id,Integer> accMap=new Map<id,Integer>();
        for(Account a: accounts){
            accMap.put(a.id,a.Opportunities.size());
        }
        for(Opportunity op:optylist){
            if(op.AccountId!=null){
                Integer count=accMap.get(op.AccountId);
                if(count>=5){
                    op.addError('Opportunities for an Account cannot be more than five');
                }
            }
        }
    }
}