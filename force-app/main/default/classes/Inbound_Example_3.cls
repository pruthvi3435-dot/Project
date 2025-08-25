public class Inbound_Example_3 implements Messaging.InboundEmailHandler{
    public Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email,Messaging.InboundEnvelope env){
      Messaging.InboundEmailResult result=new Messaging.InboundEmailResult();
        try{
            Case c=new Case();
            c.Subject=email.subject;
            c.priority='Normal';
            c.status='New';
            c.Description=email.plainTextBody;
            c.origin='Email';
            insert c;
            List<Attachment> attachments=new List<Attachment>();
            Messaging.InboundEmail.binaryAttachment[] files=email.binaryAttachments;
            for(Messaging.InboundEmail.binaryAttachment b: files){
                Attachment a=new Attachment();
                a.ParentId=c.Id;
                a.Name=b.fileName;
                a.body=b.body;
                attachments.add(a);
            }
            insert attachments;
            result.success=true;
        }catch(Exception e){
            result.success=false;
        }
        return result;
    }
}