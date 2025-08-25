public class Custom_List_2 {
    public List<Account> accounts {get;set;}
    public List<Contact> contacts {get;set;}
    
    public List<String> accFields {get;set;}
    public List<String> conFields {get;set;}
    
    public List<String> accHeaders {get;set;}
    public List<String> conHeaders {get;set;}

    public Custom_List_2() {
        accounts = [SELECT Id, Name, Phone, Industry, Rating FROM Account LIMIT 5];
        contacts = [SELECT Id, LastName, FirstName, Phone FROM Contact LIMIT 5];

        accFields  = new List<String>{'Name','Phone','Industry','Rating'};
        conFields  = new List<String>{'LastName','FirstName','Phone'};

        accHeaders = new List<String>{'Account Name','Account Phone','Business Type','Customer Rating'};
        conHeaders = new List<String>{'Surname','Given Name','Contact Number'};
    }
}