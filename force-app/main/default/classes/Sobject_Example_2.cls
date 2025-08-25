public class Sobject_Example_2 {
    public Opportunity opty {set;get;}
    public Lead mylead {set;get;}
    public Account acc;
    public Sobject_Example_2(){
        opty= new Opportunity();
        mylead= new Lead();
    }
}