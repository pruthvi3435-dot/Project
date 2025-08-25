public class RepeatExample1 {
    public List<Account> accList { get; set; }
    public RepeatExample1() {
        accList = [SELECT Name, Industry,Rating,(select LastName,Email from Contacts) FROM Account LIMIT 5];
    }
}