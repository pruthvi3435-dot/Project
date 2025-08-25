public class PBTableExample1 {

    // List of Accounts to display
    public List<Account> accList { get; set; }

    public PBTableExample1() {
        // Query Accounts with related Contacts
        accList = [
            SELECT Id, Name,
                   (SELECT Id, LastName, Email FROM Contacts)
            FROM Account
            LIMIT 10
        ];
    }
}