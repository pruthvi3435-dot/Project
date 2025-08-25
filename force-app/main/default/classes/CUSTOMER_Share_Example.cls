public class CUSTOMER_Share_Example {
    public static void shareRecord(List<CUSTOMER__c> customers){
        List<CUSTOMER__Share> share=new List<CUSTOMER__Share>();
        for(CUSTOMER__c c:customers){
            if(c.City__c=='Hyderabad'){
                CUSTOMER__Share os=new CUSTOMER__Share();
                os.ParentId=c.Id;
                os.UserOrGroupId=c.Usershare__c;
                os.AccessLevel='Read';
                os.RowCause='Manual';
                share.add(os);                
            } 
        }
        insert share;
    }
}