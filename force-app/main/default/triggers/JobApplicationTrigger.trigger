trigger JobApplicationTrigger on Job_Application__c (before insert, before update) {

    JobApplicationHandler.processApplications(Trigger.new);

}