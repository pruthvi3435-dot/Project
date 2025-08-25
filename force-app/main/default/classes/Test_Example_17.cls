@isTest
public class Test_Example_17 {

    @isTest
    static void testCustomSettingsMethod() {
        // Call the method being tested
        Test.startTest();
        Apex_Example_17.customSettings();
        Test.stopTest();

        // Verify that the record was inserted
        LiveData__c result = [SELECT Name, Amount__c, Email__c FROM LiveData__c WHERE Name = 'Pruthvi' LIMIT 1];

        // Assertions
        System.assertEquals('Pruthvi', result.Name);
        System.assertEquals(600, result.Amount__c);
        System.assertEquals('customemail@gmail.com', result.Email__c);
    }
}