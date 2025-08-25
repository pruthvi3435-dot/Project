trigger CUSTOMER_share_Trigger on CUSTOMER__c (after insert) {
    CUSTOMER_Share_Example.shareRecord(Trigger.new);
}