@isTest
public class Test_Demo_15 {
    @isTest static void invoke(){
        Test_Data_Demo.create();
        Apex_Example_14 ae=new Apex_Example_14();
        String cron='0 10 12 6 8 ?';
        Test.startTest();
        Id jobId=System.Schedule('One',cron,ae);
        Test.stopTest();
        Integer count=[select count() from Account where CreatedDate=TODAY];
        system.assertEquals(0,count);
        // we want to know weather the job is scheduled at the right time or not.at what time it is scheduled and at what time it is registered both of them are same or not.
        //ant job we have scheduled that is internally registered with cornTrigger 
        CronTrigger ct=[select id,cronExpression from CronTrigger where Id=:jobId];
        system.assertEquals(cron,ct.CronExpression);
    }
}