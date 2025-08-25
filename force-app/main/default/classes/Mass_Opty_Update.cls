public class Mass_Opty_Update {
    public List<Opportunity> opty {set;get;}
    public Mass_Opty_Update(Apexpages.StandardSetController controller){
        String[] fields=new String[]{'Name','StageName','CloseDate'};
            controller.addFields(fields);
        opty=(List<Opportunity>)controller.getSelected();
    } 
    public PageReference updateData(){
        for(Opportunity op: opty){
            op.StageName='Closed Won';
            op.CloseDate=System.Today();
        }
        update opty;
        PageReference p=new PageReference('/006');
        return p;
           }
}