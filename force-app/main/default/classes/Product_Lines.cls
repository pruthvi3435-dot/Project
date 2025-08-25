public class Product_Lines {
    public List<ProdWrapper> products {set;get;}
    public Integer rowNo {set;get;}
    public Product_Lines(){
        products =new List<ProdWrapper>();
       // add();
       // add();
       // add();  // initially 3 records are there
        for(Integer i=0;i<=3;i++){
            ProdWrapper pw=new ProdWrapper();
            products.add(pw);
        }
       
    }
    public void add(){
        ProdWrapper pw=new ProdWrapper();
        Integer size=products.size();
        //initial size=4
        //This adds rows for i = 0, 1, 2, 3 → 4 rows total.
        //Therefore, the initial size is 4.
        //row number counts as 0,1,2,3 so final row in the initial setting is 3
        if(rowNo>=size-1){   
        products.add(pw);
        }else{
            products.add(rowNo+1,pw);
        }
    }
    public void delRow(){
        products.remove(rowNo);
    }
}