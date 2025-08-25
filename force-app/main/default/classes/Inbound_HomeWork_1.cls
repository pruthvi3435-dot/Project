public class Inbound_HomeWork_1 implements Messaging.InboundEmailHandler{
      public Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email,Messaging.InboundEnvelope env){
      Messaging.InboundEmailResult result=new Messaging.InboundEmailResult();
        try{
            String fromadd=email.fromAddress;
            String subject=email.subject;
            String body=email.plainTextBody;
            Contact con=[select id from Contact where email=:fromadd LIMIT 1];
            Case c=new Case();
            c.Subject=subject;
            c.Description=body;
            c.ContactId=con.Id;
            c.Origin='Email';
            c.Priority='Normal';
            c.Status='New';
            insert c;
            result.success=true;
        }catch(Exception e){
            result.success=false;
            Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
            String[] toadd=new String[]{email.fromAddress};
            msg.setToAddresses(toadd);
            msg.setSubject('Case not created reason');
            msg.setPlainTextBody('The case is not created as you have no registered contact in the org. So please first register!');
            msg.setSenderDisplayName('AgentSalesforce111');
            Messaging.Email[] emails=new Messaging.Email[]{msg};
                Messaging.sendEmail(emails);
        }
        return result;
    }
}