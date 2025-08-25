@isTest
public class Test_Example_3 {
@isTest
    static void testME(){
        Apex_Example_3 ae=new Apex_Example_3(); //if we want to test the method callMe I should know the value of industry
         ae.industry='Energy';
        ae.callMe();
        System.assertEquals('warm',ae.rating);
        System.assertEquals(50000,ae.amount);
        ae.industry='Banking';
        ae.callMe();
        System.assertEquals('Hot',ae.rating);
        System.assertEquals(10000,ae.amount);
    }
        
}