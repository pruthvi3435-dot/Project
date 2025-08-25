trigger Opty_share_Trig on Opportunity (after insert) {
    List<Opportunity> optyList=Trigger.new;
    Opty_Share_Example.shareRecord(optyList);
}