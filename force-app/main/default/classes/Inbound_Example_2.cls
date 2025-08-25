public class Inbound_Example_2 implements Messaging.InboundEmailHandler{
    public Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email,Messaging.InboundEnvelope env){
      Messaging.InboundEmailResult result=new Messaging.InboundEmailResult();
        try{
            Contact con=new Contact();
            con.LastName=email.fromName;
            con.Email=email.fromAddress;
            con.Phone='1234';
            con.description=email.plainTextBody;
            insert con;
            result.success=true;
        }catch(Exception e){
            result.success=false;
        }
        return result;
}
}