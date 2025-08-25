trigger ACC_Team_Example on Account (after insert) {
   Account_Team_Example.create(Trigger.new);
}