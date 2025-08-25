public class ListExample {
    public List<Account> accs   {Set;get;}
     public List<Contact> cons   {Set;get;}
     public List<String> accFields   {Set;get;}
     public List<String> conFields   {Set;get;}
    public ListExample(){
        accs=[select name,phone,industry from Account];
        cons=[select lastname,firstname,phone,email from Contact];
        accFields=new List<String>{'name','phone','industry'};
        confields=new List<String>{'lastname','firstname','phone','email'};
    }
    
}