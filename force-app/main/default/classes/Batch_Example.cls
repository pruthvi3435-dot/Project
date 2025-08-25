global class Batch_Example implements Database.Batchable<sobject>{
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,StageName,CloseDate from Opportunity where CreatedDate=THIS_YEAR';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc,List<Opportunity> scope){
        for(Opportunity op: scope){
            op.StageName='Closed Won';
            op.CloseDate=System.Today();
        }
        update scope;
    }
    global void finish(Database.BatchableContext bc){
     AsyncApexJob jb=[select id,TotalJobItems,JobItemsProcessed,NumberOfErrors from AsyncApexJob where id=:bc.getJobId()];
     Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
        String[] toadd=new String[]{'pruthvi3435@gmail.com'};
        String body='Dear Admin,<br/>Batch Operation with BatchId:<b> '+jb.Id;
        body=body+'</b><br/><br/> Processed Successfully<br/> Total JobItems:<b>'+jb.TotalJobItems;
        body=body+'</b><br/><br/> Number of Errors:<b>'+jb.NumberOfErrors+'</b>';
        msg.setToaddresses(toadd);
        msg.setSubject('Batch Status');
        msg.setHtmlBody(body);
        Messaging.Email[] emails=new Messaging.Email[]{msg};
            Messaging.sendEmail(emails);       
    }

}