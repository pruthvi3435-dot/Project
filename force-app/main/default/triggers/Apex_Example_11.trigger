trigger Apex_Example_11 on Opportunity (before update) {
Opty_Example.invoke(Trigger.oldMap,Trigger.newMap);
}