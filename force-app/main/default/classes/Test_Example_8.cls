@isTest
public class Test_Example_8 {
    @testSetup static void create(){
        Opportunity op=new Opportunity();
        op.Name='Testing';
        op.StageName='Prospecting';
        op.CloseDate=System.Today()+15;
        insert op;
    }
    @isTest
    static void testMe1(){
        Apex_Example_8 ae=new Apex_Example_8();
        ae.callMe();
        List<Opportunity> optyList=[select id,stageName,CloseDate from Opportunity];
        for(Opportunity op:optyList){
        System.assertEquals('Closed Won',op.StageName);
        System.assertEquals(System.Today(),op.CloseDate);
        }
    }
    @isTest 
    static void testMe2(){
        Apex_Example_8 ae=new Apex_Example_8();
        ae.show();
        Integer count=[select count() from Opportunity where CreatedDate=TODAY];
        System.assertEquals(0,count);
    }
   
}