public class Apex_Example_6 {
    public void create(){
        Opportunity op=new Opportunity();
        op.Name='Testing';
        op.StageName='Prospecting';
        op.CloseDate=System.Today()+15;
        insert op;
    }
}