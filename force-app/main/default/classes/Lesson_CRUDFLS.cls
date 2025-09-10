
public without sharing class Lesson_CRUDFLS {
    @AuraEnabled
    public static void updateEmail(Id contactId, String newEmail) {
        // Missing CRUD/FLS checks; user might not have permission to edit Email
        Contact c = [SELECT Id, Email FROM Contact WHERE Id = :contactId];
        c.Email = newEmail;
        update c;
    }
}
