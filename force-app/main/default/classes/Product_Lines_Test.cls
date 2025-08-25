public class Product_Lines_Test {
    public List<ProdWrapper_Test> products { get; set; }
    public Integer rowNo { get; set; }

    public Product_Lines_Test() {
        products = new List<ProdWrapper_Test>();
        for (Integer i = 0; i < 4; i++) {
            ProdWrapper_Test pw = new ProdWrapper_Test();
            pw.rowIndex = i;
            products.add(pw);
        }
    }

    public void add() {
        ProdWrapper_Test pw = new ProdWrapper_Test();
        pw.rowIndex = rowNo + 1;
        if (rowNo >= products.size() - 1) {
            products.add(pw);
        } else {
            products.add(rowNo + 1, pw);
        }
        updateRowIndexes();
    }

    public void delRow() {
        if (rowNo < products.size()) {
            products.remove(rowNo);
            updateRowIndexes();
        }
    }

    // Helper method to update row indexes
    private void updateRowIndexes() {
        for (Integer i = 0; i < products.size(); i++) {
            products[i].rowIndex = i;
        }
    }
}