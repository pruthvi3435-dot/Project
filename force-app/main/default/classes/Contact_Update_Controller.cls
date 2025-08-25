public class Contact_Update_Controller {
    public Account acc {set;get;}  
    public List<Contact> contacts {set;get;}
    public Contact_Update_Controller(Apexpages.StandardController controller){
        // controller will return only id of the record, if you want anyother fields other
        // than id we need to add those fields to controller
        String[] fields=new String[]{'Name','Phone','Industry','Rating'};
            controller.addFields(fields);
        acc=(Account)controller.getRecord();
        contacts=[select id,email,lastName,firstName,Phone from Contact where accountid=:acc.Id];
    }
    public PageReference invoke(){
        List<Messaging.SingleEmailMessage> emails=new List<Messaging.SingleEmailMessage>();
        //it is not a single email, every contact should get their data-so List
        for(Contact c:contacts){
            Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
            String[] toadd=new String[]{c.email};
            String body='Dear '+c.firstName;
            body=body+'<br/> Update your Contact details <br/>';
            body=body+'Email: '+c.email+'<br/> Phone: '+c.Phone+'<br/> Thanks <br/> Sales Team';
            msg.setSubject('Update Contact details');
            msg.setHtmlBody(body);
            msg.setToAddresses(toadd);
            emails.add(msg);
        }
        Messaging.sendEmail(emails);
        PageReference p=new PageReference('/'+acc.Id);
        return p;
    }
}