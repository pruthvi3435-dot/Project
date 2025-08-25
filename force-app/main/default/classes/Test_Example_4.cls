@isTest
public class Test_Example_4 {
     @isTest
    static void testMe(){
        Example_Test_4 et =new Example_Test_4();
        et.create();
        Integer count =[select count() from Account where name='Testing'];
        System.assertEquals(1,count);
    }
}