trigger Lead_Queue_Trig on Lead (before insert, after insert) {
    if(Trigger.isBefore && Trigger.isInsert){
    Lead_queue1.call(Trigger.new);
     }
    if(Trigger.isAfter && Trigger.isInsert){
    Lead_queue1.invoke(Trigger.new);
    }
}