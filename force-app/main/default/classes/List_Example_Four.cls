public class List_Example_Four {
    public List<AccountInfo> accounts {set;get;}
    public AccountInfo ac {set;get;}
    public List_Example_Four(){
        accounts= new List<AccountInfo>();
        ac= new AccountInfo();
        ac.acc= new Account();
        ac.con= new Contact();
    }
    public void addEle(){
        accounts.add(ac);
        ac= new AccountInfo();
    }

}