
@RestResource(urlMapping='/webgoat/*')
global without sharing class Lesson_RestAPI {
    @HttpGet
    global static String getMe() {
        // Vulnerable: no validation/sanitization; possible SOQLi
        RestRequest req = RestContext.request;
        String id = req.params.get('id');
        String soql = 'SELECT Name FROM Contact WHERE Id = \'{0}\''
            .replace('{0}', id);
        Contact c = (Contact) Database.query(soql);
        return c != null ? c.Name : null;
    }
}
