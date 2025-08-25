public class Remote_Example {
 @RemoteAction
    public static String callMe(String name){   // return type is String
        String result='MyName: '+name;
        return result;
    }
}
//in the entire visual force no where we called a method with parameter. thumb rule is every 
//method we called in the visual force is a method without parameters(even constroucter without
//parameter Except in the extension concept
//RemoteAction :
// 1.It is defined as Static
// 2. It will have a return type
// 3.It will have a parameter
//)