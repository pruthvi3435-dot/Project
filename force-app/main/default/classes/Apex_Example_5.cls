public class Apex_Example_5 {
    public String lastName;
    public String firstName;
    public String phone;
    public void create(){
        Contact con=new Contact();
        con.lastName=lastName;
        con.firstName=firstName;
        con.Phone=phone;
        insert con;
    }
       

}