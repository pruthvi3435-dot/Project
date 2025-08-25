public class DataTableExample1 {
    public List<Account> accList { get; set; }
    public DataTableExample1() {
        accList = [SELECT Name, Industry, Phone FROM Account LIMIT 5];
    }
}