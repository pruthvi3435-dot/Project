public class Map_Example_One {
    public Map<String,List<String>> cityMap {set;get;}
    public List<SelectOption> cities         {set;get;}
    public List<SelectOption> places          {set;get;}
    public String citySelected               {set;get;}
    public Map_Example_One(){
        cities = new List<SelectOption>();
        places = new List<SelectOption>();
        SelectOption n= new SelectOption('none','-None-');
        cities.add(n);
        places.add(n);
        cityMap = new Map<String,List<String>>();
        List<String> hPlaces= new List<String>{'SRNagar','LBNagar'};
        List<String> bPlaces= new List<String>{'Ecity','Marthali'}; 
        List<String> cPlaces= new List<String>{'Thambaram','Chrompate'};
         cityMap.put('Hyd',hPlaces);
        cityMap.put('Ban',bPlaces);
        cityMap.put('Che',cPlaces);
        Set<String> keys= cityMap.keySet();
        for(String s : keys)
        {
             SelectOption op= new SelectOption(s,s);
        cities.add(op);          
        }
    }
    public void search(){
        places.clear();
        SelectOption n= new SelectOption('none','-None-');
        places.add(n);
        if(citySelected != 'none')
        {
            List<String> myPlaces= cityMap.get(citySelected);
            for(String s : myPlaces)
            {
                SelectOption op= new SelectOption(s,s);
                 places.add(op);
            }
        }
    }
}