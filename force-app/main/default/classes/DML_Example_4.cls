public class DML_Example_4 {
    public void create(){
        Savepoint sp=Database.setSavepoint();
        try{
            Account acc=new Account();
            acc.Name='TCS';
            acc.Phone='040-1234';
            acc.Industry='Banking';
            insert acc;
            Contact con=new Contact();
            con.FirstName='Satish';
            con.Phone='022-1223';
            insert con; 
        }
        catch(Exception e){
            Database.rollback(sp);
        }
    }
}