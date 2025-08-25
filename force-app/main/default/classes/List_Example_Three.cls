public class List_Example_Three {
    public List<tcs> companies {set;get;}
    public tcs tc {set;get;}
    public List_Example_Three(){
        companies= new List<tcs>();
        tc= new tcs();
        tc.ld = new Lead();
        tc.op = new Opportunity();
    }
    public void addit(){
        companies.add(tc);
        tc= new tcs();
    }

   public void clear(){
        companies.clear();
    }

}