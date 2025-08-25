public class Schema_Example_4 {
    // field API name is the key and Schema.SObjectFieldtoken is the value
    // this token is used to get the field's metadata(like type,label,length,picklist values)
    public Map<String,Schema.SObjectField> fldMap {set;get;}
    public Schema_Example_4(){
        Schema.DescribeSobjectResult result=Account.SobjectType.getDescribe();
        fldMap=result.fields.getMap();
    }

}