public class Custom_List {
    public List<Account> accounts {set;get;}
    public List<Contact> contacts {set;get;}
    public List<String> accFields {set;get;}
    public List<String> conFields{set;get;}
    public Custom_List(){  
        accounts=[select id,Name,Phone,Industry,Rating from Account LIMIT 4];
        contacts=[select id,LastName,FirstName,Phone from Contact LIMIT 4];
        accFields=new List<String>{'Name','Phone','Industry','Rating'};
            conFields=new List<String>{'LastName','FirstName','Phone'};
    }
}