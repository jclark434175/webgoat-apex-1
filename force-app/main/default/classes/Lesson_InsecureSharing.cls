
public without sharing class Lesson_InsecureSharing {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAllAccounts() {
        // No sharing means users can see data they shouldn't
        return [SELECT Id, Name, AnnualRevenue FROM Account ORDER BY CreatedDate DESC LIMIT 200];
    }
}
