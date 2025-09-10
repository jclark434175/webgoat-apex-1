
public without sharing class Lesson_SOQLInjectionController {
    public String query { get; set; }
    public List<Contact> results { get; set; }

    public PageReference doSearch() {
        try {
            // Intentionally vulnerable: user input directly concatenated into SOQL
            String soql = 'SELECT Id, Name, Email FROM Contact WHERE Name LIKE \'%' + query + '%\'';
            results = Database.query(soql);
        } catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, e.getMessage()));
        }
        return null;
    }
}
