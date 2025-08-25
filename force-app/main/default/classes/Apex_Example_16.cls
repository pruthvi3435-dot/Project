public class Apex_Example_16 {
    public Pagereference create(){
        Account acc=new Account();
        acc.Name='Pagereference';
        acc.Phone='002354';
        insert acc;
        Pagereference p=new Pagereference('/'+acc.Id);
        return p;
    }

}