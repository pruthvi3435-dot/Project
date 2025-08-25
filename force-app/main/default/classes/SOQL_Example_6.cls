public class SOQL_Example_6 {
    public List<Account> accounts {set;get;}
    public SOQL_Example_6(){
        accounts = [select Name,phone,industry,(select lastName,firstName from contacts),(select Name,stageName from Opportunities),(select subject,priority,status from Cases) from Account];
    }

}