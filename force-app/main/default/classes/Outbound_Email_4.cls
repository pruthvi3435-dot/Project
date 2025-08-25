public class Outbound_Email_4 {
    public void invoke(){
        //fetch the document and create the emailFileAttachement
        Document d=[select Name,Body,ContentType from Document where Name='Test'];
        Messaging.EmailFileAttachment eft1=new Messaging.EmailFileAttachment();
        eft1.setFileName(d.Name);
        eft1.setBody(d.Body);
        eft1.setContentType(d.ContentType);
        //convert the VF page and create emailfileAttachment
        PageReference p=Page.Test_Page;
        Blob body=p.getContentAsPdf();
        Messaging.EmailFileAttachment eft2=new Messaging.EmailFileAttachment();
        eft2.setFileName('InvoicePage.pdf');
        eft2.setBody(body);
        //eft1.setContentType('pdf');
        
        Messaging.EmailFileAttachment[] files=new Messaging.EmailFileAttachment[]{eft1,eft2};
            
        EmailTemplate et=[select id from EmailTemplate where name='Account_Confirmation'];
        Contact con=[select id,AccountId from Contact where Phone='9812'];
        
        Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        msg.setTemplateId(et.Id);
        msg.setTargetObjectId(con.Id);
        msg.setWhatId(con.AccountId);
        msg.setFileAttachments(files);
        Messaging.Email[] emails=new Messaging.Email[]{msg};
            Messaging.sendEmail(emails);        
    }
}