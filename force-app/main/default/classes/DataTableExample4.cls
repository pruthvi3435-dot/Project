public class DataTableExample4 {
    public List<Account> accList { get; set; }
    
    public DataTableExample4() {
        // Fetch first 5 accounts with related contacts
        accList = [
            SELECT Id, Name, 
                   (SELECT Id, LastName, Email FROM Contacts)
            FROM Account
            LIMIT 5
        ];
    }
}