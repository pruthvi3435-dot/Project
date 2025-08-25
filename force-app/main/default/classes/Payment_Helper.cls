public class Payment_Helper {
    public static void beforeinsert(List<Payment__c> payments){
        for(Payment__c p:payments){
            if(p.Employee__c==null){
                p.addError('Choose the Employee');
            }
        }
    }
   public static void afterInsert(List<Payment__c> payments){
      Map<Id,List<Payment__c>> payMap=new Map<Id,List<Payment__c>>();
       for(Payment__c p: payments){                               
           Id empId=p.Employee__c;
           List<Payment__c> payList=new List<Payment__c>();   //it gives employeeid and corresponding payments
           Boolean flag=payMap.containsKey(empId);
           if(flag==true){
               payList=payMap.get(empId);
               payList.add(p);
               payMap.put(empId,payList);
           }else{
               payList.add(p);
               payMap.put(empId,payList);
           }
       }
       Map<Id,Decimal> empMap=new Map<Id,Decimal>();
       Set<Id> empIds=payMap.keySet();
       for(Id key: empIds){
           List<Payment__c> pays=payMap.get(key);
           Decimal sum=0;
           for(Payment__c pa:pays){
               sum=sum+pa.Amount__c;
           }
           empMap.put(key,sum);
       }
       List<Employee__c> employees=[select id,Total__c from Employee__c where Id in:empIds];
       for(Employee__c e:employees){
           e.Total__c=empMap.get(e.Id)+e.Total__c;
       }
       update employees;
    }
    public static void deleteData(List<Payment__c> payments){
      Map<Id,List<Payment__c>> payMap=new Map<Id,List<Payment__c>>();
       for(Payment__c p: payments){                               
           Id empId=p.Employee__c;
           List<Payment__c> payList=new List<Payment__c>();   //it gives employeeid and corresponding payments
           Boolean flag=payMap.containsKey(empId);
           if(flag==true){
               payList=payMap.get(empId);
               payList.add(p);
               payMap.put(empId,payList);
           }else{
               payList.add(p);
               payMap.put(empId,payList);
           }
       }
       Map<Id,Decimal> empMap=new Map<Id,Decimal>();
       Set<Id> empIds=payMap.keySet();
       for(Id key: empIds){
           List<Payment__c> pays=payMap.get(key);
           Decimal sum=0;
           for(Payment__c pa:pays){
               sum=sum+pa.Amount__c;
           }
           empMap.put(key,sum);
       }
       List<Employee__c> employees=[select id,Total__c from Employee__c where Id in:empIds];
       for(Employee__c e:employees){
           e.Total__c=e.Total__c-empMap.get(e.Id);
       }
       update employees;
    }
    public static void afterUpdate(Map<Id, Payment__c> oldMap, Map<Id, Payment__c> newMap) {        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}