trigger position_trigger on Position__c (after insert) {
  Position_Share.call(Trigger.new);
}