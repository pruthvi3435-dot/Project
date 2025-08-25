@isTest
public class Test_Data_Demo {
    public static void create(){      // you can also return. that is without void
        Account acc=new Account();
        acc.Name='Batch';
        acc.Phone='040-1234';
        acc.Industry='Banking';
        insert acc;
    }
}