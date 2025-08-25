public class Account_New_Controller {
    public Account acc {set;get;}    // always we don't use StandardController=Account (no) it may be Contact or other thing ,so we are not sure what is the StandardController that is the reason it is saving the data like sobject
    public Account_New_Controller(Apexpages.StandardController controller){
        // when we say Apexpages.StandardController, whatever the record we are refering 
        // in Account_New_Page.vfp that record is transfered here as a parameter 
        // (to this apex class)
     /*Whatever the record we are refering how do we get it?*/        
        acc=(Account)controller.getRecord(); //standard controller is going to accept sobject        
    }
    public PageReference save(){
        PageReference p;
        Integer count=[select count() from Account where Name=:acc.Name];
        if(count>0){
            Apexpages.Message msg=new Apexpages.Message(Apexpages.Severity.Error,'Duplicate Record found');
            Apexpages.addMessage(msg);
        }else{
            insert acc;
            p=new PageReference('/'+acc.Id);
        }
        return p;
    }

}