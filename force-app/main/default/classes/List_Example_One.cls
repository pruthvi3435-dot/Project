public class List_Example_One {
    public Account acc {set;get;}
    public List<Account> accounts {set;get;}
    public List_Example_One(){
        acc= new Account();
        accounts= new List<Account>();
    }
    public void addMe(){
        accounts.add(acc);
        acc= new Account();
    }
    public void clearData(){
        accounts.clear();
    }

}