public class AccountSearchController {
    
    public String searchText { get; set; }
    public List<Account> accounts { get; set; }

    public AccountSearchController() {
        accounts = new List<Account>();
    }

    public void searchAccounts() {
        if (String.isNotBlank(searchText)) {
            String searchPattern = searchText + '%'; // starts with
            String query = 'SELECT Id, Name FROM Account WHERE Name LIKE \'' + searchPattern + '\'';
            accounts = Database.query(query);
        } else {
            accounts = new List<Account>();
        }
    }
}