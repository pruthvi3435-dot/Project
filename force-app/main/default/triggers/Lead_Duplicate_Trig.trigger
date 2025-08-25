trigger Lead_Duplicate_Trig on Lead (before insert) {
  Lead_Duplicate_Check.call(Trigger.New);
}