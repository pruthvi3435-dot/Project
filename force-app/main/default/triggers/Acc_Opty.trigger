trigger Acc_Opty on Account (after insert) {
      List<Account> accounts=Trigger.new;
    Acc_Opty_Handler.create(accounts);
}