trigger Opty_Stage_Share on Opportunity (after update) {
     Opty_Share_Handler.create(Trigger.oldMap,Trigger.newMap);
     Opty_Share_Handler.invoke(Trigger.oldMap,Trigger.newMap);
}