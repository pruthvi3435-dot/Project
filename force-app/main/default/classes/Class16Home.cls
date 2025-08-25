public class Class16Home {
    public Account acc {set;get;}
    public Contact con {set;get;}
    public AcWrap aw {set;get;}
    public Opportunity opt {set;get;}
    public String usename {set;get;}
    public PriceBook2 pb {set;get;}
    public Class16Home(){
        aw= new AcWrap();
        acc=new Account();
            acc.Name=aw.name;
            acc.Phone=aw.phone;
            acc.Industry=aw.industry; 
        con=new Contact();
            con.lastName=aw.lastName;
            con.firstName=aw.firstName;
            con.Phone=aw.cphone;        
    }
}