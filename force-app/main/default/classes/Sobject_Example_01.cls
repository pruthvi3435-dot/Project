public class Sobject_Example_01 {
    public Account acc {set;get;}
    public Sobject_Example_01(){
        acc= new Account();
        acc.put('Name','wipro');
    }
}