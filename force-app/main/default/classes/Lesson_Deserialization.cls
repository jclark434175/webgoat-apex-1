
public without sharing class Lesson_Deserialization {
    @AuraEnabled
    public static String runDeser(String payload) {
        // Insecure: user fully controls SOQL parts via untyped JSON
        Map<String, Object> data = (Map<String, Object>) JSON.deserializeUntyped(payload);
        String sobj = (String) data.get('sobject');
        String field = (String) data.get('field');
        String id = (String) data.get('id');

        String soql = 'SELECT ' + field + ' FROM ' + sobj + ' WHERE Id = \'{0}\''
            .replace('{0}', id);
        SObject sob = Database.query(soql);
        Object val = sob.get(field);
        return val == null ? null : String.valueOf(val);
    }
}
