public class Schedule_Example implements Schedulable{
    public void execute(SchedulableContext sc){
        // delete all Accounts created in last 10 days
        List<Account> accounts=[select id from Account where CreatedDate=LAST_N_DAYS: 10];
        delete accounts;
    }

}