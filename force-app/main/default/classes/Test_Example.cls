@isTest
public class Test_Example {
    @isTest
    static void testMe(){
        Example_Test_3 et= new Example_Test_3();
        et.industry='Banking';
        et.invoke();
        System.assertEquals('Hot',et.rating);
        System.assertEquals('Public',et.ownership);
        et.industry='Energy';
        et.invoke();
        System.assertEquals('Warm',et.rating);
        System.assertEquals('Private',et.ownership);
    }

}