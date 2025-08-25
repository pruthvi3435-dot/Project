public class hello {
    public List<ProductWrapper> productList { get; set; }

    public hello() {
        productList = new List<ProductWrapper>();
        productList.add(new ProductWrapper()); // Start with one row
    }

    public void addRow() {
        productList.add(new ProductWrapper());
    }

    public void saveProducts() {
        List<Product2> productsToInsert = new List<Product2>();
        for (ProductWrapper pw : productList) {
            if (String.isNotBlank(pw.name)) {
                Product2 p = new Product2(Name = pw.name, IsActive = true);
                productsToInsert.add(p);
            }
        }

        if (!productsToInsert.isEmpty()) {
            insert productsToInsert;
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Products saved successfully.'));
            productList.clear(); // Reset the list
            productList.add(new ProductWrapper()); // Start with one empty row
        } else {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Enter at least one product name.'));
        }
    }
}