public class Apex_Example_7 {
    public void callMe(){
        List<Account> accounts=[select id,rating from Account];
        for(Account a:accounts){
            a.rating='Hot';
        }
        update accounts;
    }
    public void invoke(){
        List<Account> accounts=[select id from Account where industry='Energy'];
        delete accounts;
    }
}