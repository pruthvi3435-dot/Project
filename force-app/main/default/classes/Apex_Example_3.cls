public class Apex_Example_3 {
 public String industry;
    public String rating; 
    public Decimal amount;
    public void callMe(){
        if(industry=='Banking'){
            rating='Hot';
            amount=10000;
        }else{
            rating='warm';
            amount=50000;
        }
    }
}