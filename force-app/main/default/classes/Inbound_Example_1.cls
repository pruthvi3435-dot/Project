public class Inbound_Example_1 implements Messaging.InboundEmailHandler{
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
        }
        return result;
    }
}