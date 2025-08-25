public class SOQ_Example_3 {
    public String accName { get; set; }
    public String accIndustry { get; set; }
    public List<Account> accounts { get; set; }

    // Static SOQL method
    public void search() {
        accounts = [SELECT Id, Name, Industry, Phone, Rating 
                    FROM Account 
                    WHERE Name = :accName AND Industry = :accIndustry];
    }

    // Dynamic SOQL method
    public void callMe() {
        String query = 'SELECT Id, Name, Industry, Phone, Rating FROM Account';
        
        if (accName != null && accName != '' && accIndustry != null && accIndustry != '') {
            query += ' WHERE Name = \'' + String.escapeSingleQuotes(accName) + 
                     '\' AND Industry = \'' + String.escapeSingleQuotes(accIndustry) + '\'';
        } else if (accName != null && accName != '') {
            query += ' WHERE Name = \'' + String.escapeSingleQuotes(accName) + '\'';
        } else if (accIndustry != null && accIndustry != '') {
            query += ' WHERE Industry = \'' + String.escapeSingleQuotes(accIndustry) + '\'';
        }

        accounts = Database.query(query);
    }
}