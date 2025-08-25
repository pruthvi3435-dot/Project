public class Schema_Example_3 {
    public List<String> customNames {set;get;}
    public Schema_Example_3(){
        customNames=new List<String>();
        Map<String,Schema.SObjectType> objMap=Schema.getGlobalDescribe();
        Set<String> objNames=objMap.keySet();
        for(String s: objNames){
            Schema.SObjectType sobj=objMap.get(s);
            Schema.DescribeSObjectResult result=sobj.getDescribe();
            if(result.isCustom()){
                customNames.add(result.getName());
            }
        }
        
        
    }

}