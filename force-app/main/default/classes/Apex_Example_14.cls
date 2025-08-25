public class Apex_Example_14 implements Schedulable {
    public void execute(SchedulableContext sc){
        List<Account> accounts=[select id from Account where CreatedDate=TODAY];
        delete accounts;
    }

}