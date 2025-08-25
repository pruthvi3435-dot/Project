public class SOQ_Example_1 {
    public String accName {set;get;}
    public List<Account> accounts {set;get;}        
    public void search(){
        String accName='WIP%';
        String query='select id,Name,Industry,Phone,Rating from Account';
        if(accName!=''){
            query=query+' where name=\''+accName+'\'';
        }
        accounts=Database.query(query);
        }
}