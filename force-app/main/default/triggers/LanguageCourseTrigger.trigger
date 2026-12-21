trigger LanguageCourseTrigger on Language_Course__c (after insert, after update, after delete) {
    // Example notification logic (keeps code simple for practice & coverage)
    if (Trigger.isInsert) {
        System.debug('New Language Course(s) inserted: ' + Trigger.new.size());
    } else if (Trigger.isUpdate) {
        System.debug('Language Course(s) updated: ' + Trigger.new.size());
    } else if (Trigger.isDelete) {
        System.debug('Language Course(s) deleted: ' + Trigger.old.size());
    }
}