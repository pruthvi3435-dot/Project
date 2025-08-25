trigger Payment_Trig on payment__c (before insert, after insert, after update,after delete) {
    if(Trigger.isBefore && Trigger.isInsert){
        Payment_Helper.beforeinsert(Trigger.new);
    }
     if(Trigger.isAfter && Trigger.isInsert){
        Payment_Helper.afterInsert(Trigger.new); 
    }
    if(Trigger.isAfter && Trigger.isDelete){
        Payment_Helper.deleteData(Trigger.old);
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        Payment_Helper.afterUpdate(Trigger.oldMap,Trigger.newMap);
    }
}