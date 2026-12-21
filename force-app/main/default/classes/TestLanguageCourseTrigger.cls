@isTest
private class TestLanguageCourseTrigger {
    @isTest
    static void testCourseTrigger() {
        // Create parent instructor (required because of Master-Detail relationship)
        Language_Course_Instructor__c instructor = new Language_Course_Instructor__c(
            Name = 'Test Instructor'
        );
        insert instructor;

        // Test insert
        Language_Course__c course = new Language_Course__c(
            Name = 'Spanish 101',
            Language_Course_Instructor__c = instructor.Id
        );
        insert course;

        // Test update
        course.Name = 'Spanish 102';
        update course;

        // Test delete
        delete course;

        // Verify deletion
        Integer remaining = [SELECT COUNT() FROM Language_Course__c WHERE Id = :course.Id];
        System.assertEquals(0, remaining, 'Course should be deleted');
    }
}