public class Apex_Example_9 {
    public void callMe(){
        User u=[select Id from User where alias='wk'];
        List<Opportunity> optyList=[select id,StageName from Opportunity where ownerId=:u.Id];
        for(Opportunity op:optyList){
            op.StageName='Closed Won';
            op.CloseDate=System.Today();
        }
        update optyList;
    }
    public void show(){
        User u=[select Id from User where alias='wk'];
        List<Opportunity> optyList=[select id,StageName from Opportunity where ownerId=:u.Id];
        delete optyList;
    }

}