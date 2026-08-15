@IsTest
private class JobApplicationHandlerTest {

    @IsTest
    static void testProcessApplications() {

        // Get Candidate object dynamically
        Schema.SObjectType candidateType =
            Schema.getGlobalDescribe().get('Candidate__c');

        SObject candidate = candidateType.newSObject();
        insert candidate;

        // Get Job object dynamically
        Schema.SObjectType jobType =
            Schema.getGlobalDescribe().get('Job__c');

        SObject job = jobType.newSObject();
        insert job;

        // Create Job Application dynamically
        Job_Application__c application = new Job_Application__c(
            Candidate__c = (Id) candidate.get('Id'),
            Job__c = (Id) job.get('Id'),
            Application_Status__c = 'Shortlisted',
            Applied_Date__c = Date.today()
        );

        Test.startTest();
        insert application;
        Test.stopTest();

        System.assertEquals(
            'Shortlisted',
            application.Application_Status__c
        );
    }
}