@isTest
public class Test_Example_10 {
@isTest
    static void testMe(){
        Account acc=new Account();
        acc.Name='Trigger1';
        acc.Phone='040-1234';
        insert acc;
        Account a=[select Ownership,Rating,Industry from Account where id=:acc.Id];
        System.assertEquals('Banking',a.Industry);
        System.assertEquals('Hot',a.Rating);
        System.assertEquals('Public',a.Ownership);
    }
}