public class Schema_Example_1 {
    public Map<String,Schema.SObjectType> objMap {set;get;}
    public Schema_Example_1(){
        objMap=Schema.getGlobalDescribe(); // this will return objects in the database in the form of map
    }

}