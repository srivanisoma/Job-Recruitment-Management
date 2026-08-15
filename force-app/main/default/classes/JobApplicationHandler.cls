public with sharing class JobApplicationHandler {

    public static void processApplications(List<Job_Application__c> applications) {

        for (Job_Application__c application : applications) {

            if (application.Application_Status__c == 'Shortlisted') {
                System.debug('Candidate shortlisted: ' + application.Name);
            }

            if (application.Application_Status__c == 'Rejected') {
                System.debug('Candidate rejected: ' + application.Name);
            }
        }
    }
}