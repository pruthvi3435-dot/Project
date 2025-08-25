@isTest
public class Test_Example_6 {
@isTest
    static void testME(){
        Apex_Example_6 ae=new Apex_Example_6();
        ae.create();
        Opportunity op=[select id,Name,StageName,CloseDate from Opportunity];
        System.assertEquals('Testing',op.Name);
        System.assertEquals('Prospecting',op.StageName);
        System.assertEquals(System.Today()+15,op.CloseDate);
    }
}