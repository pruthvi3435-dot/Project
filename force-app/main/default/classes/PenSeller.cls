public class PenSeller {
    public static void sellPen() {
        // Step 1: Get the Standard Pricebook (default price list)
        Pricebook2 pb = [SELECT Id FROM Pricebook2 WHERE IsStandard = true LIMIT 1];
        // Step 2: Create a Product called "Pen"
        Product2 pen = new Product2(Name = 'Pen', IsActive = true);
        insert pen;
        // Step 3: Add the Pen to the pricebook with price ₹10
        PricebookEntry penEntry = new PricebookEntry(
            Product2Id = pen.Id,
            Pricebook2Id = pb.Id,
            UnitPrice = 10,
            IsActive = true
        );
        insert penEntry;
        // Step 4: Create an Opportunity (a sales deal)
        Opportunity opp = new Opportunity(
            Name = 'Pen Deal',
            CloseDate = Date.today().addDays(7), // deal will close in 7 days
            StageName = 'Prospecting',           // early stage of sale
            Pricebook2Id = pb.Id                 // connect to the pricebook
        );
        insert opp;
        // Step 5: Add 5 Pens to the Opportunity (sale)
        OpportunityLineItem oli = new OpportunityLineItem(
            OpportunityId = opp.Id,          // link to the opportunity
            PricebookEntryId = penEntry.Id,  // link to the Pen
            Quantity = 5,                    // customer wants 5 pens
            UnitPrice = 10                   // each pen is ₹10
        );
        insert oli;
        System.debug('✅ Pen sold successfully!');
    }
}