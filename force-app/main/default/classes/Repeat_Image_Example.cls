public class Repeat_Image_Example {
    public List<position__c> products { get; set; }
    
    public Repeat_Image_Example() {
        // Example: Fetch products with image URLs
        products = [
            SELECT Name, Image_URL__c 
            FROM position__c 
            WHERE CreatedDate=THIS_WEEK
            LIMIT 10
        ];
    }
}