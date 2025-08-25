public class Outbound_Email_1 {
    public void invoke(){
        Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        String[] toadd=new String[]{'pruthvi3435@gmail.com'};
        String[] bccadd=new String[]{'devaprakash@gmail.com'};
        String[] ccadd=new String[]{'abc@gmail.com'};
        msg.setToAddresses(toadd);
        //msg.setBccAddress(bccadd);
        //msg.setCcAddress(ccadd);
        msg.setSubject('Test mail for Outbound');
        msg.setPlainTextBody('This is a test email sent using apex class');
        
        Messaging.SingleEmailMessage mail=new Messaging.SingleEmailMessage();
        mail.setToAddresses(toadd);
        mail.setSubject('HTML body test message');
        String body='<h1> Dear Customer,<br/><br/>';
        body=body+'Name:<i>Pruthvi</i><br/><br/>';
        body=body+'Phone:<i>040-1234</i><br/><br/>Thanks<br/>SalesTeam</h1>';
        mail.setHtmlBody(body);
        mail.setSenderDisplayName('agentforce231');
        mail.setInReplyTo('devaprakash3435@gmail.com');
        Messaging.Email[] emails=new Messaging.Email[]{mail,msg};
        Messaging.sendEmail(emails);
    }
}