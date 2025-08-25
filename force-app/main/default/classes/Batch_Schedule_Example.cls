global class Batch_Schedule_Example implements Database.Batchable<sobject>,Schedulable {
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,Name from Account where CreatedDate=LAST_MONTH';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Account> scope){
        Database.delete(scope,false);
    }
    global void finish(Database.BatchableContext bc){
        Batch_Schedule_Example be=new Batch_Schedule_Example();
        String cron='0 28 11 4 8 ?';
        System.schedule('BatchTest',cron,be);
    }
    public void execute(SchedulableContext sc){
        //Batch_Schedule_Example be=new Batch_Schedule_Example();
        //Id jobId=Database.executeBatch(be);
    }
}