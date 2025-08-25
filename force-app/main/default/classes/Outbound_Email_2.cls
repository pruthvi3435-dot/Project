public class Outbound_Email_2 {
    public void invoke(){
    List<Lead> leads=[select id,FirstName,LastName,Phone,Email from Lead where CreatedDate=TODAY];
    List<Messaging.Email> emails=new List<Messaging.Email>();
        for(Lead my:leads){
            String[] toadd=new String[]{my.email};
            String body='Dear Customer,<br/>';
            body=body+'Your service request is received with following details<br/>';
            body=body+'<b>First Name:</b><i>'+my.FirstName+'</i><br/>';
            body=body+'<b>Last Name:</b><i>'+my.LastName+'</i><br/>';
            body=body+'<b>Phone:</b><i>'+my.phone+'</i><br/>';
            body=body+'<b>Email:</b><i>'+my.email+'</i><br/>';
            Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
            msg.setToAddresses(toadd);
            msg.setSubject('Lead Service Request');
            msg.setHtmlBody(body);
            msg.setSenderDisplayName('agentforce123');
            emails.add(msg);               
       }
        Messaging.sendEmail(emails);
    }
}