public class Action_Support_Example {
    public Map<String,List<String>> cityMap {set;get;}
    public String citySelected {set;get;}
    public List<SelectOption> cities {set;get;}
    public List<SelectOption> places {set;get;}
    public Action_Support_Example(){
        cityMap=new Map<String,List<String>>();
        List<String> hplaces=new List<String>{'SRNagar','LBNagar'};
        List<String> bplaces=new List<String>{'ECity','Marthali'};
        List<String> cplaces=new List<String>{'Thambaram','Chromepet'};  
    cityMap.put('Hyd',hplaces);
   cityMap.put('Ban',bplaces);
        cityMap.put('Che',cplaces);
    cities=new List<SelectOption>();
    places=new List<SelectOption>();
        SelectOption n=new SelectOption('none','-None-');
        cities.add(n);
        places.add(n);
        Set<String> keys=cityMap.keySet();
        for(String s:keys){
            SelectOption op=new SelectOption(s,s);
            cities.add(op);
            
        }
      }
    public void setOptions(){
        places.clear();
        SelectOption n=new SelectOption('none','-None-');
        places.add(n);
        if(citySelected !='none'){
            List<String> myPlaces=cityMap.get(citySelected);
            for(String s:myPlaces){
                SelectOption op=new SelectOption(s,s);
                places.add(op);
            }
        }
    }

}