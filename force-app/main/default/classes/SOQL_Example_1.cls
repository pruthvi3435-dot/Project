public class SOQL_Example_1 {
    public List<Account> accounts {set;get;}
    public SOQL_Example_1(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account];
    }
    public void fetchAll(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account ALL ROWS];
    }
    public void setLimit(){
      accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account Limit 5];
    }
    public void setmyLimit(){
        Integer count=3;
      accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account Limit : count];
    }
    public void setOffset(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account offset 5];
    }
    public void setMyOffset(){
        Integer count=10;
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account offset : count];
    }
    public void offsetLimit(){
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account Limit 5 offset 10];
    }
    public void myoffsetLimit(){ 
        Integer star=5;
        Integer count=10;
        accounts= [select id,Name,Phone,Industry,CreatedDate,LastModifiedDate,LastViewedDate from Account Limit : star offset :count];
    }
}