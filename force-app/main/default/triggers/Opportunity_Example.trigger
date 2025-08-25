trigger Opportunity_Example on Opportunity (before insert) {
    List<Opportunity> optylist=Trigger.new;
    Account_Trigger_Handler2.beforeinsert(optylist);
}