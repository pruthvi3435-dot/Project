public class Action_Function_Example {
    public String Industry {set;get;}
    public String rating {set;get;}
    public String name {set;get;}
    public String result {set;get;}
    public void callMe(){
        if(Industry=='Banking'){
            rating='Hot';
        }else{
            rating='Warm';
        }
        result='Name: '+name+' Industry: '+industry+' Rating: '+rating;          
    }
    public void emptyMsg(){
        rating='';
        result='';
    }

}