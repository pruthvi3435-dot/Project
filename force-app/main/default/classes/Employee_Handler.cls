public class Employee_Handler {
    public static void deleteMe(Map<Id,Employee__c> empMap){
        Set<id> empIds=empMap.keySet();
        List<payment__c> payments=[select id from payment__c where Employee__c in:empIds];
        delete payments;
    }
}