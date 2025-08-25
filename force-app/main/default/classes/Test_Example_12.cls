@isTest
public class Test_Example_12 {
@testSetup 
    static void invoke(){
        Lead l=new Lead();
        l.lastName='M';
        l.FirstName='Satish';
        l.Company='Testing';
        insert l;
    }
    @isTest
    static void testMe(){
        Apex_Example_12 ae=new Apex_Example_12();
        Test.startTest();
        Id jobId=Database.executeBatch(ae,10);
        Test.stopTest();
        Lead myLead=[select id,LeadSource,Rating from Lead];
        system.assertEquals('Web',myLead.LeadSource);
        system.assertEquals('Cold',myLead.Rating);
    }
}