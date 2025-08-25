public class SOQL_Example_2 {
    public List<Account> accounts {set;get;}
    public SOQL_Example_2(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account];
    }
    public void sortName(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account order by Name ASC];
    }
   public void sortDESCName(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account order by Name DESC];
    } 
    public void sortNamePhone(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account order by Name ASC,Phone DESC];
    }
}