public class Position_Share {
    public static void call(List<Position__c> positions){
        User u=[select id from User where firstName='wilson'];
        List<Position__Share> share=new List<Position__Share>();
        for(Position__c p: positions){
            if(p.Manager__c=='Approved'){
                Position__Share ps=new Position__Share();
                ps.ParentId=p.Id;
                ps.UserOrGroupId=u.id;
                ps.RowCause='Manual';
                ps.AccessLevel='Edit';
                share.add(ps);
            }
        }
        insert share;
    }

}