trigger Cust_Setting_Example on Account (before insert) {
   TestData__c t=TestData__c.getInstance(userinfo.getUserId());
    if(t.Active__c==true){
        for(Account a: Trigger.new){
            a.Rating='Cold';
            a.Phone='1234';
            a.Ownership='Public';            
        }
    }
}