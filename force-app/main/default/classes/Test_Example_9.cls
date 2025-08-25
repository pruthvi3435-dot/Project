@isTest
public class Test_Example_9 {
    @testSetup static void create(){
        User u=[select id from User where alias='wk'];
        Opportunity op=new Opportunity();
        op.Name='Testing';
        op.StageName='Prospecting';
        op.CloseDate=System.Today()+10;
        op.OwnerId=u.Id;
        insert op;
    }
@isTest
    static void test1(){
        Apex_Example_9 ae=new Apex_Example_9();
        ae.callMe();
                User u=[select id from User where alias='wk'];
        List<Opportunity> optyList=[select id,stageName,CloseDate from Opportunity where OwnerId=:u.Id];
        for(Opportunity op:optyList){
        System.assertEquals('Closed Won',op.StageName);
        System.assertEquals(System.Today(),op.CloseDate);
        }

    }
    @isTest 
    static void test2(){
        Apex_Example_9 ae=new Apex_Example_9();
        ae.show();
        User u=[select Id from User where alias='wk'];
        Integer count=[select count() from Opportunity where ownerId=:u.Id];
        System.assertEquals(0,count);
        
    }
}