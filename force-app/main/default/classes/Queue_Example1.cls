public class Queue_Example1 implements Queueable{
    public void execute(QueueableContext ae){
        Queue_Example ac=new Queue_Example();
        Id jobId=System.enqueueJob(ac);
        List<Contact> contacts=[select id from Contact where CreatedDate=TODAY];
        delete contacts;
    }
}