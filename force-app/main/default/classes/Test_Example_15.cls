@isTest
public class Test_Example_15 {
    testmethod static void testEmail(){
        Apex_Example_15 ae=new Apex_Example_15();
        Boolean flag=false;
        Test.startTest();
        try{
        ae.sendEmail();
            flag=true;
        }catch(Exception e){
          flag=false;
        }
        Test.stopTest();
        system.assertEquals(true,flag,'Testing the mail- Message can be written here');
        
    }
}