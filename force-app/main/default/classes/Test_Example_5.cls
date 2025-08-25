@isTest
public class Test_Example_5 {
@isTest
    static void testMe(){
        Apex_Example_5 ae=new Apex_Example_5();
        ae.lastName='raj';
        ae.firstName='pruthvi';
        ae.phone='900';
        ae.create();
        Integer count=[select count() from Contact where lastName=:ae.lastName and firstName=:ae.firstName];
        System.assertEquals(1,count);
    }
}