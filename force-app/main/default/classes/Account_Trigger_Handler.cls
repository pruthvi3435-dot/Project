public class Account_Trigger_Handler {
    //advantage of static method= classname.method (otherwise we have to create a 
                  //          object and call it)
    public static void beforeinsert(List<Contact> contacts){ //this method receives the contact records passed from the trigger. no need of SOQL query to get contacts
      Set<id> accIds=new Set<id>(); // List<Contact> contacts is Trigger.new
        for(Contact c:contacts){
            if(c.AccountId!=null){
            accIds.add(c.AccountId);
            }
        }
     List<Account> accounts=[select id,Name,(select id from Contacts) from Account where Id in:accIds];
     Map<Id,Integer> accMap=new Map<Id,Integer>();
        for(Account a: accounts){
            Integer count=a.contacts.size();
            accMap.put(a.id,count);
        }   
        for(Contact c:contacts){
            if(c.AccountId!=null){
            Integer count=accMap.get(c.AccountId);
            if(count>=2){
                c.addError('We cannot creat more than two contacts for an account');
            }
            }
        }
    }
        
}
// if we want to run this method we should pass list of contacts
// we want it to run from a trigger.on contact object we are writing this trigger