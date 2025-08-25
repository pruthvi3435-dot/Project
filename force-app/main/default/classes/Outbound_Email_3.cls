public class Outbound_Email_3 {
    public void invoke(){
        EmailTemplate et=[select id from EmailTemplate where name='Account_Confirmation'];
        Contact con=[select id,AccountId from Contact where Phone='9812'];
        Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        msg.setTemplateId(et.Id);
        msg.setTargetObjectId(con.Id);
        msg.setWhatId(con.AccountId);
        Messaging.Email[] emails=new Messaging.Email[]{msg};
            Messaging.sendEmail(emails);
    }
}