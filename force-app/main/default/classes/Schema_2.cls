public class Schema_2 {
    public List<String> fields {set;get;}
    public Schema_2(){
        Schema.DescribeSObjectResult result=Account.SObjectType.getDescribe();
        Map<String,Schema.SObjectField> fldMap=result.fields.getMap();
        Set<String> keys=fldMap.keySet();
        fields=new List<String>(keys);
    }

}