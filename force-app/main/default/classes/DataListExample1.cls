public class DataListExample1 {
    public List<Account> accList { get; set; }
    public DataListExample1() {
        accList = [SELECT Name,Industry,(select LastName,Email from Contacts) FROM Account LIMIT 5];
    }
}