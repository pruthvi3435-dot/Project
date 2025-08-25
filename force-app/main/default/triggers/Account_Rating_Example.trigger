trigger Account_Rating_Example on Account (before insert) {
    List<Account> accounts=Trigger.new;
    for(Account a:accounts){
        a.Rating='HOT';
        a.Phone='040-123';
    }

}