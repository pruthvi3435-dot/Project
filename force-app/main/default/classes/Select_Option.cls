public class Select_Option {
    public List<SelectOption> options {set;get;}
    public List<SelectOption> places  {set;get;}
    public Select_Option(){
        SelectOption op1= new SelectOption('none','-None-');
        SelectOption op2= new SelectOption('Hyd','Hyd');
        SelectOption op3= new SelectOption('Ban','Ban');
        SelectOption op4= new SelectOption('Che','Che');
        options= new List<SelectOption>();
        options.add(op1);
        options.add(op2);
        options.add(op3);
        options.add(op4);
        List<String> myPlaces= new List<String>{'Kurnool','Anantapur','Kadapa'};
        places= new List<SelectOption>();
        for(String p : myPlaces)
        {
            SelectOption op= new SelectOption(p,p);
            places.add(op);
        }
    }

}