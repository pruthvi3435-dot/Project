public class Mass_Owner_Update {
    public List<Account> accounts {set;get;}
    public Mass_Owner_Update(Apexpages.StandardSetController controller){
        String[] fields = new String[]{'Name','Owner.Name'}; 
        controller.addFields(fields);
        accounts=(List<Account>)controller.getSelected();
    }
    public PageReference invoke(){
        User u=[select id from User where firstName='wilson'];
        for(Account a: accounts){           
            a.OwnerId=u.Id;
        }
        Database.update(accounts,false);
        PageReference p=new PageReference('/001/o');
         return p;                                                 
    }
}