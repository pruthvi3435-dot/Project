public class DML_Example_1 {
    public String accName {set;get;}
    public String phone {set;get;}
    public String industry {set;get;}
    public String rating {set;get;}
public PageReference create(){
    PageReference p;
    Integer count=[select count() from Account where Name=:accName];
    if(count>0){
        Apexpages.Message msg=new Apexpages.Message(Apexpages.severity.Error,'Duplicate Record Exists');
        Apexpages.addMessage(msg);
    }else{
        Account acc=new Account();
        acc.Name=accName;
        acc.phone=phone;
        acc.Industry=industry;
        acc.rating=rating;
        insert acc;
        p= new PageReference('/'+acc.Id);
    }
    return p;
}
    public void cancel(){
        accName=null;
        phone=null;
        industry=null;
        rating=null;
    }
}