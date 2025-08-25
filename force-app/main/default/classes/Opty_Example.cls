public class Opty_Example {
    public static void invoke(Map<Id,Opportunity> oldMap,Map<Id,Opportunity> newMap){
        Set<Id> keys=oldMap.keySet();
        for(Id k:keys){
            Opportunity old=oldMap.get(k);
            Opportunity newOpt=newMap.get(k);
            if(old.StageName!=newOpt.StageName && newOpt.StageName=='Closed Won'){
                newOpt.CloseDate=System.Today(); // you are trying to modify so before update. after update you can only read
            }
        }
    }
}