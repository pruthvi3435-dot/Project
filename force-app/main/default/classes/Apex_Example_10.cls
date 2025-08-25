public class Apex_Example_10 {
    public static void invoke(List<Account> accounts){
        for(Account a: accounts){
            a.Rating='Hot';
            a.Industry='Banking';
            a.OwnerShip='Public';
        }
    }
}