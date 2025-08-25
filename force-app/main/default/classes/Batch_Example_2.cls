global class Batch_Example_2 implements Database.Batchable<sobject>,Database.stateful{
 public Map<Id,List<String>> accMap ;
    global Batch_Example_2(){
        accMap=new Map<Id,List<String>>();
    }
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query='select id,Name,OwnerId from Account';
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext bc,List<Account> scope){
        for(Account a: scope){
            if(accMap.containsKey(a.OwnerId)){
               List<String> names=accMap.get(a.OwnerId);
                names.add(a.Name);
                accMap.put(a.OwnerId,names);
            }else{
                List<String> names=new List<String>();
                names.add(a.Name);
                accMap.put(a.OwnerId,names);
            }
        }
    }
    
    global void finish(Database.BatchableContext bc){
        Set<Id> keys= accMap.KeySet(); // keys contain ownerIds
        List<User> users=[select id,Email from User where id in:keys]; //from OwnerIds we get Users
        Map<Id,String> userMap=new Map<Id,String>(); // for userid,userEmail
        for(User u:users){
            userMap.put(u.Id,u.Email);
        } // if we want send email to Users we need their Emails so Soql is used to get them
        
        
        List<Messaging.Email> emails=new List<Messaging.Email>();
        for(Id k:keys){
            String email=userMap.get(k);
            if(email=='pruthvi3435@gmail.com'|| email=='gvijayanirmala3435@gmail.com'){
            Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();            
            String[] toadd=new String[]{email};
            msg.setToaddresses(toadd);
            msg.setSubject('Names of Accounts Assigned To You');
            String body='';
            List<String> accountNames=accMap.get(k);
            for(String a:accountNames){
                body=body+'<br/>'+a;
            }
            msg.setHtmlBody(body);
            emails.add(msg);
            }
        }
        Messaging.sendEmail(emails);
        }
    }