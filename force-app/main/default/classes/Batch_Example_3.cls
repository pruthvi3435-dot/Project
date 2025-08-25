global class Batch_Example_3 implements Database.Batchable<sobject> {
    global String query;
    global String fieldName;
    global String value;
    global Batch_Example_3(String query,String fieldName,String value){
        this.query=query;
        this.fieldName=fieldName;
        this.value=value;
    }
    global Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<sobject> scope){
        for(sobject s:scope){
            s.put(fieldName,value);
        }
        update scope;
    }
    global void finish(Database.BatchableContext bc){
        
    }

}