@isTest
public class Test_Example_16 {
    testmethod static void pageTest(){
        Apex_Example_16 ae=new Apex_Example_16();
        Test.startTest();
        Pagereference result=ae.create();
        Test.stopTest();
        system.assertNotEquals(NULL,result);
        system.assert(result.getUrl().startsWith('/001'),'The URL should strat with /001');
    }
}