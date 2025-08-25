public class SOQL_Example_3 {
    public String accName {set;get;}
    public String accIndustry {set;get;}
    public List<Account> accounts {set;get;}    
    public void search(){
        accounts= [select id,Name,Industry,Phone,Rating from Account where Name=:accName and Industry=:accIndustry];
    }
    public void callMe(){
        String query='select id,Name,Industry,Phone,Rating from Account';
        if(accName!='' && accIndustry!=''){
            query=query+' where name=\''+accName+'\' and industry=\''+accIndustry+'\'';
        }
        else if(accName!='')
        {
            query=query+' where name=\''+accName+'\'';
        }
        else if(accIndustry!='')
        {
            query=query+' where industry=\''+accIndustry+'\'';
        }
        accounts = Database.query(query);
    }
}