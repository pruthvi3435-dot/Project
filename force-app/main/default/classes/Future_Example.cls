public class Future_Example {
    @future
    public static void callMe(){
        System.debug('call me one');
        System.debug('call me two');
        System.debug('call me three');
    }
    @future
    public static void invoke(){
        System.debug('invoke me one');
        System.debug('invoke me two');
        System.debug('invoke me three');
    }
    public void show(){
        System.debug('show me one');
        System.debug('show me two');
        callMe();
        System.debug('show me three');
        System.debug('show me four');
        invoke();
        System.debug('show me five');
        System.debug('show me six');
    }
}