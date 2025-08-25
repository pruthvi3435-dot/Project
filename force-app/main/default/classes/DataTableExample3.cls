public class DataTableExample3 {
    public List<Account> accList { get; set; }
    
    public DataTableExample3() {
        // Query some accounts to display in the table
        accList = [SELECT Id, Name, Industry FROM Account LIMIT 5];
    }
}