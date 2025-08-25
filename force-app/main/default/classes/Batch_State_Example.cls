global class Batch_State_Example implements Database.Batchable<sobject>,Database.stateful {
  public Integer count=0;
    public static Integer size=0;
    global Database.QueryLocator start(Database.BatchableContext bc){
        string query='select id,Name from Account';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Account> scope){
        for(Account a: scope){
            count=count+1;
            size=size+1;
        }
    }
    global void finish(Database.BatchableContext bc){
        Account acc=new Account();
        acc.Name='Batch Count:'+count+'size:'+size;
        acc.Phone='040-1234';
        insert acc;
    }
}