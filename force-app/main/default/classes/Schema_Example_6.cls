public class Schema_Example_6 {
    public Map<String,List<String>> pickMap {set;get;}
    public Schema_Example_6(){
       pickMap=new Map<String,List<String>>();// name of picklist field and list of options
        //fetch description of Account
        Schema.DescribeSObjectResult result=Account.SObjectType.getDescribe();
        //get the fields of the given sobject
        Map<String,SObjectField> fldMap=result.fields.getMap();
        //get the field names
        Set<String> fieldNames=fldMap.keySet();
        for(String s:fieldNames){
            Schema.SObjectField fld=fldMap.get(s);
            //get description of the field
            Schema.DescribeFieldResult fldResult=fld.getDescribe();
            if(fldResult.getType()==Schema.DisplayType.PICKLIST){
                List<Schema.PickListEntry> options=fldResult.getPickListValues();
                List<String> values=new List<String>();
                for(Schema.PicklistEntry p:options){
                    values.add(p.getLabel());
                }
                pickMap.put(fldResult.getLabel(),values);
            }
        }
    }

}