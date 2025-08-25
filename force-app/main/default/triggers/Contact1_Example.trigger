trigger Contact1_Example on Contact (before insert) {
    List<Contact> contacts=Trigger.new;
    Account_Trigger_Handler.beforeinsert(contacts);

}