global class Apex_Example_12 implements Database.Batchable<sobject> {
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,firstName,LeadSource,rating from Lead';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Lead> leads){
        for(Lead l:leads){
            l.LeadSource='Web';
            l.Rating='Cold';
        }
        update leads;
    } 
    global void finish(Database.BatchableContext bc){
        
    }

}