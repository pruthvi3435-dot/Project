global class Apex_Example_13 implements Database.Batchable<sobject>{
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,OwnerId from Account';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Account> scope){
        User u=[select Id from User where alias='wk'];
        for(Account a:scope){
            a.OwnerId=u.Id;
        }
        update scope;
    }
    global void finish(Database.BatchableContext bc){
        
    }
}