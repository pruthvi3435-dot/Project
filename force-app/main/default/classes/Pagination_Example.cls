public class Pagination_Example {
    public Apexpages.StandardSetController controller{set;get;}
    public Integer noPages {set;get;}
    public Pagination_Example(){
        List<Opportunity> opty=[select id,Name,StageName,CloseDate,Amount from Opportunity];
        controller=new Apexpages.StandardSetController(opty);
        controller.setPageSize(5);
        Integer size=controller.getResultSize();
        noPages=(Integer)Math.ceil((Decimal)size/5);
            }
    public List<Opportunity> getOpty(){
        List<Opportunity> op=(List<Opportunity>)controller.getRecords();
        return op;
    }
}