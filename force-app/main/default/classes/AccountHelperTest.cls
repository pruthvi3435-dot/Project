@isTest
private class AccountHelperTest {
    @isTest
    static void testCreateAccount() {
        // Call the method
        Account result = AccountHelper.createAccount('Test Account');

        // Query to check if the account was inserted
        Account acc = [SELECT Name FROM Account WHERE Id = :result.Id];

        // Assertions to validate results
        System.assertNotEquals(null, acc);
        System.assertEquals('Test Account', acc.Name);
    }
}