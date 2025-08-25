public class DML_Example_3 {
    public Account acc {set;get;}
    public List<Contact> contacts {set;get;}
    public DML_Example_3(){
        acc=new Account();
        contacts=new List<Contact>();
        add();
    }
    public void add(){
        Contact c=new Contact();
        contacts.add(c);
    }
    public PageReference create(){
        insert acc;
        for(Contact c: contacts){
            c.AccountId=acc.id;
        }
        insert contacts;
        PageReference p=new PageReference('/'+acc.id);
        return p;
    }

}