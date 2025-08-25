@isTest
 public class TestExample4 {
 testmethod static void testMe(){
        Apex_Example_4 ae=new Apex_Example_4();
            ae.leadSource='Web';
            ae.callMe();
            System.assertEquals('Ravi',ae.lastName);
            System.assertEquals('Yadav',ae.firstName);
            ae.leadSource='Email';
            ae.callMe();
            System.assertEquals('Pavan',ae.lastName);
            System.assertEquals('Yadav',ae.firstName);
        }
    }