public class Lead_queue1 {
    public static Group gr=[select id from Group where Name='Capital' and Type='Queue'];    
    public static void call(List<Lead> leads){ 
    for(Lead l: leads){
        if(l.LeadSource=='Web'){
            l.OwnerId=gr.Id;
        }
    }
}
    public static void invoke(List<Lead> leads){
    List<GroupMember> members=[select UserOrGroupId from GroupMember where GroupId=:gr.Id]; 
    Set<Id> userIds=new Set<Id>();
    for(GroupMember gm: members){
        userIds.add(gm.UserOrGroupId);
    }
     List<User> user=[select id,Name,Email from User where Id in: userIds];
     List<Messaging.Email> emails=new List<Messaging.Email>(); 
     for(Lead l: leads){
        if(l.LeadSource=='Web'){
            for(User u: user){
                Messaging.SingleEmailMessage msg=new Messaging.SingleEmailMessage();
                String[] toadd=new String[]{u.Email};
                    String body='Dear User<br/>';
                    body=body+'Name= '+u.Name;
                    body=body+'<br/> A new Lead is Assigned for working to your Team';
                 msg.setToAddresses(toadd);
                msg.setSubject('Lead Task');
                msg.setHtmlBody(body);
                msg.setSenderDisplayName('Manager');
                emails.add(msg);                
            }
        }
    }
    Messaging.SendEmail(emails);
}
}