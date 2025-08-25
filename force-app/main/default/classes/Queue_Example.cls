public class Queue_Example implements Queueable{
    public void execute(QueueableContext ac){
        List<Account> accounts = [select id from Account where CreatedDate=TODAY];
        delete accounts;
    }
}