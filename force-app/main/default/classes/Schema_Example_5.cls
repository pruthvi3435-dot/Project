public class Schema_Example_5 {
    public Map<String,Object> fldMap {set;get;}
    public Schema_Example_5(){
        Schema.DescribeFieldResult result=Account.AnnualRevenue.getDescribe();
        fldMap=new Map<String,Object>();
        fldMap.put('Label',result.getLabel());
        fldMap.put('Type',result.getType()); //DataType
        fldMap.put('Name',result.getName());
        fldMap.put('IsFormule',result.isCalculated()); // is it a formula field?
        fldMap.put('Aggregate',result.isAggregatable()); // is it rollup summary field
        fldMap.put('Length',result.isAutoNumber());
        fldMap.put('CaseSensitive',result.isCaseSensitive());
        //fldMap.put('Default',result.getDefaultValue());
        fldMap.put('Length',result.getLength());
        fldMap.put('SObject',result.getSObjectField());
    }

}