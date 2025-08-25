@isTest
public class Test_Class_1 {
    @isTest
    static void testMe(){
        Example_Test_1 et =new Example_Test_1();
        et.invoke();
        System.assertEquals('Samkiran',et.name);
        System.assertEquals('Hyd',et.city);
        et.call();
         System.assertEquals('Praveen',et.name);
        System.assertEquals('Ban',et.city);
    }  
}