public class Apex_Example_8 {
   public void callMe(){
   List<Opportunity> optyList=[select id,StageName,CloseDate from Opportunity];
       for(Opportunity op: optyList){
           op.StageName='Closed Won';
       op.CloseDate=System.Today();
   }
    update optyList;
     }
    public void show(){
        List<Opportunity> optyList=[select id from Opportunity where CreatedDate=TODAY];
        delete optyList;
    }    
}