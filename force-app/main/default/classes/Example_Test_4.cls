public class Example_Test_4 {
    public Account acc;
    public void create(){
        acc =new Account();
        acc.Name= 'Testing';
        acc.Phone= '040-1234';
        insert acc;
    }
    public void updateDate(){
        List<Account> accounts =[select id, name,rating from Account where createdDate=TODAY];
        for(Account a: accounts){
            a.rating='Hot';
        }
        update accounts;
    }

}