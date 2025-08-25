public class Apex_Example_15 {
    public void sendEmail(){
        Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        String[] toadd=new String[]{'pruthvi@gmail.com'};
            msg.setToAddresses(toadd);
        msg.setSubject('Test class Email');
        String body='this is to send email and test it through test class';
        msg.setPlainTextBody(body);
        Messaging.Email[] emails= new Messaging.Email[]{msg};
            Messaging.sendEmail(emails);
    }
}