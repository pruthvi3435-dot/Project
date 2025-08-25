public class AccountWrapper {
    public Account acc {set;get;}
    public List<Contact> conList {set;get;}
    public List<Opportunity> oppList {set;get;}
    public List<AccountWrapper> AccountWrapper {set;get;}

    // No-argument constructor
    public AccountWrapper() {
        acc = new Account();                     // create empty account
        conList = new List<Contact>();           // create empty contact list
        oppList = new List<Opportunity>();       // create empty opportunity list
    }
    public void callMe(){
   List<Account> accounts = [ SELECT Id, Name,(SELECT FirstName, LastName FROM Contacts),(SELECT Name, Amount FROM Opportunities) FROM Account];
   List<AccountWrapper> wrapperList = new List<AccountWrapper>();

   for (Account acc : accounts) {
    AccountWrapper wrapper = new AccountWrapper(); // create empty wrapper

    wrapper.acc = acc;                     // assign account
    wrapper.conList = acc.Contacts;        // assign related contacts
    wrapper.oppList = acc.Opportunities;   // assign related opportunities

    wrapperList.add(wrapper);
}
}
}