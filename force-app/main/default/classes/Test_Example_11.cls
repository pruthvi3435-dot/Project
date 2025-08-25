@isTest
public class Test_Example_11 {
@testSetup
    static void create(){
        Opportunity op=new Opportunity();
        op.StageName='Prospecting';
        op.CloseDate=System.Today()+15;
        op.Name='Testing';
        insert op;
    }
    @isTest
    static void testMe(){
        Opportunity op=[select id,StageName,CloseDate from Opportunity];
        op.StageName='Closed Won';
        update op;
        Opportunity myOpt=[select id,StageName,CloseDate from Opportunity where Id=:op.Id];
        System.assertEquals(myOpt.CloseDate,System.Today());
    }
}