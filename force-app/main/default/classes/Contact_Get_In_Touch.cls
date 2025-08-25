public class Contact_Get_In_Touch {
    public Contact con {set;get;}
    public Contact_Get_In_Touch(Apexpages.StandardController controller){
        String[] fields=new String[]{'LastName','FirstName','Phone','Email'};
            controller.addFields(fields);
        con=(Contact)controller.getRecord();
    }
    public PageReference sendMail(){
        Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        String[] toadd=new String[]{con.email};
        msg.setToAddresses(toadd);
        msg.setSubject('Stay_In_Touch_Alert');
        String body='<h2>Dear Customer,<br/>';
        body=body+'LastName: '+con.LastName;
        body=body+'<br/>Phone: '+con.Phone;
        body=body+'<br/>Please update the latest contact details';
        msg.setHtmlBody(body);
        Messaging.Email[] emails=new Messaging.Email[]{msg};
            Messaging.sendEmail(emails);
        PageReference p=new PageReference('/'+con.Id);
        return p;
    }
}