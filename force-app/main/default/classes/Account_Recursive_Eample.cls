public class Account_Recursive_Eample {
    public static Boolean flag=true;
    public static void callMe(){
        if(flag==true){
        flag=false;   
        Account acc=new Account();
        acc.Name='Recursive';
        acc.Phone='040-1234';
        acc.Industry='Banking';
        insert acc;
    }
}
}