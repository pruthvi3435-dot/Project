public class Opty_Share_Handler {
    public static void create(Map<Id,Opportunity> oldMap,Map<Id,Opportunity> newMap){
        
        Set<Id>  ownerIds=new Set<Id>();
        List<Opportunity> optyList=newMap.values(); //all opportunity records go into optyList
        for(Opportunity op:optyList){
            ownerIds.add(op.OwnerId);  //all Opportunity ownerIds go into ownerIds
        }
        List<User> users=[select id,ManagerId from User where id in:ownerIds];
        Map<Id,Id> userManagerMap=new Map<Id,Id>();
        for(User u:users){
            userManagerMap.put(u.id,u.ManagerId);
        }
        
        List<OpportunityShare> share=new List<OpportunityShare>();
        Set<Id> optyIds=oldMap.keySet();  //we are getting all the Opportunity record Ids
        for(Id key:optyIds){
            Opportunity old=oldMap.get(key);
            Opportunity newOpty=newMap.get(key);
            if(old.StageName!='Closed Won' && newOpty.StageName=='Closed Won'){
                OpportunityShare os=new OpportunityShare();
                    os.OpportunityId=key;
                    Id manager=userManagerMap.get(newOpty.ownerId); //newOpty.ownerId is u.id
                    os.OpportunityAccessLevel='Read';
                    os.UserOrGroupId=manager;
                    os.RowCause='Manual';
                    share.add(os);               
            }
        }
        insert share;
    }
    public static void invoke(Map<Id,Opportunity> oldMap,Map<Id,Opportunity> newMap){
       Set<Id> optyIds=oldMap.keySet();
        List<OpportunityTeamMember> teams=new List<OpportunityTeamMember>();
        for(Id key:optyIds){
            Opportunity old=oldMap.get(key);
            Opportunity newOpt=newMap.get(key);
            if(old.OwnerId!=newOpt.OwnerId){
                OpportunityTeamMember otm=new OpportunityTeamMember();
                otm.OpportunityId=key;
                otm.UserId=old.OwnerId;
                otm.OpportunityAccessLevel='Read';
                otm.TeamMemberRole='Account Manager';
                   teams.add(otm);
            }
            
        }
        insert teams;        
    }
}