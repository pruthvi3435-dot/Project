trigger EmployeePay_Handler on Employee__c (before delete) {
   Employee_Handler.deleteMe(trigger.oldMap);
}