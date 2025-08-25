global class Batch_Example_1 implements Database.Batchable<sobject>{
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,Name,Type from Opportunity';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Opportunity> scope){
        for(Opportunity op:scope){
            op.Type='New Customer';
        }
        update scope;
        System.debug('SubJob: '+bc.getChildJobId());
    }
    global void finish(Database.BatchableContext bc){
        AsyncApexJob job=[select id,status,JobType from AsyncApexJob where id=:bc.getJobId()];
        System.debug('Status: '+job.status);
    }

}