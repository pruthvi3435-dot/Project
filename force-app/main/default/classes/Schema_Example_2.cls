//DescribeSobjectResult:
//this class contains all the methods required to return the properties of the given sobject
public class Schema_Example_2 { // we want to get the properties    
    public Map<String,Object> objResult {set;get;}
    public Schema_Example_2(){
        Schema.DescribeSObjectResult result=Account.SObjectType.getDescribe();
        objResult=new Map<String,Object>();
        objResult.put('Label',result.getLabel());
        objResult.put('Plural',result.getLabelPlural());
        objResult.put('Custom',result.isCustom());
        objResult.put('CustomSetting',result.isCustomSetting());
        objResult.put('Read',result.isAccessible());
        objResult.put('Edit',result.isUpdateable());
        objResult.put('Delete',result.isDeletable());
        objResult.put('UnDelete',result.isUnDeletable());
        objResult.put('Queury',result.isQueryable());
        objResult.put('Search',result.isSearchable());
        objResult.put('Mergeable',result.isMergeable());
        objResult.put('MRU Enabled',result.isMruEnabled()); //MRU-most recently used 
    
    }
}