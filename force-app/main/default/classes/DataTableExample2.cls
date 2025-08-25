public class DataTableExample2 {
    public List<Account> accList { get; set; }
    
    public DataTableExample2() {
        // Fetch first 5 accounts (change limit as needed)
        accList = [SELECT Id, Name, Industry FROM Account LIMIT 5];
    }
    
    public void saveRecords() {
        update accList;
        ApexPages.addMessage(new ApexPages.Message(
            ApexPages.Severity.CONFIRM, 
            'Records updated successfully.'
        ));
    }
}