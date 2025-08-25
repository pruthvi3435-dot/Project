@isTest
public class Test_Example_13 {

    testmethod static void invoke(){
        Test_Data_Demo.create();  //TestFactory: this will call the class.this will create sample data (instead of creating testSetup everytime we can use this)
        Apex_Example_13 ae=new Apex_Example_13();
        Test.startTest();
        Id jobId=Database.executeBatch(ae,10);
        Test.stopTest();
        Account acc=[select Id,OwnerId from Account];
        User u=[select id from User where alias='wk'];
        system.assertEquals(u.Id,acc.OwnerId);
    }
}