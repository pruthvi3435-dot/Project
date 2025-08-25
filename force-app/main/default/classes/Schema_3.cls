public class Schema_3 {
    public Map<String,String> options {set;get;}
    public Schema_3(){
        options =new Map<String,String>();
        Schema.DescribeFieldResult result=Account.Industry.getDescribe();
        if(result.getType()==Schema.DisplayType.PICKLIST){
            List<Schema.PicklistEntry> myList=result.getPicklistValues();
            for(Schema.PicklistEntry p:myList){
                options.put(p.getLabel(),p.getValue());
            }
        }
    }

}