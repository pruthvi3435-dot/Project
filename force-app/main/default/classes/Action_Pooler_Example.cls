public class Action_Pooler_Example {
    public String result {set;get;}
    public Integer count {set;get;}
    public Action_Pooler_Example(){
        count=0;
        result='Time: '+System.now()+' Count:'+count;        
    }
    public void callMe(){
        count=count+1;
        result='Time: '+System.now()+' Count:'+count;
    }

}