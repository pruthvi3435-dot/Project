@isTest
public class Test_Class_2 {
      @isTest
    static void testMe(){
        Example_Test_2 et= new Example_Test_2();
        et.setData();
        System.assertEquals('Banking',et.industry);
        System.assertEquals('Hot',et.rating);
    }
}