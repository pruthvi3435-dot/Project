@isTest
public class Test_Example_7 {
    @testSetup static void create(){
       Account acc=new Account();
        acc.Name='Testing';
        acc.Industry='Energy';
        acc.Phone='0124556';
        insert acc;        
    }
    testmethod static void testme(){        
        Apex_Example_7 ae=new Apex_Example_7();
        ae.callMe();
        Account a=[select id,rating from Account];
        System.assertEquals('Hot',a.rating);
    }
    testmethod static void testMe2(){
        Apex_Example_7 ae=new Apex_Example_7();
        ae.invoke();
        Integer count=[select count() from Account where industry='Energy'];
        system.assertEquals(0,count);
    }
}