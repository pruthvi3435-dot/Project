public class SOQL_Where_1 {
    public String selected {set;get;}
    public List<SelectOption> options {set;get;}
    public List<Account> accounts {set;get;}
    public SOQL_Where_1(){
        options= new List<SelectOption>();
        SelectOption n= new SelectOption('none','-None-');
        options.add(n);
        List<String> industries= new List<String>{'Banking','Education','Housing','Energy'};
            for(String s : industries)
        {
            SelectOption op= new SelectOption(s,s);
            options.add(op);
        }
    }
    public void show(){
        String industry= selected;
        accounts= [select id,Name,Phone,Industry from Account where Industry=:industry];
    }
    public void call(){
        String query= 'select id,Name,Phone,Industry from Account';
        if(selected!='none')
        {
           query=query+' where Industry=\''+selected+'\''; 
        }
        accounts=Database.query(query);            
    }                    
}