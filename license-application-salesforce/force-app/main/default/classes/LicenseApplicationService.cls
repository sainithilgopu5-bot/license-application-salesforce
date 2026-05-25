public with sharing class LicenseApplicationService {

    public static List<License_Application__c> getSubmittedApplications() {
        return [
            SELECT Id, Applicant_Name__c, Contact_Email__c, Application_Type__c, Status__c, Submitted_Date__c
            FROM License_Application__c
            WHERE Status__c = 'Submitted'
        ];
    }

    public static List<AggregateResult> getCountByApplicationType() {
        return [
            SELECT Application_Type__c applicationType, COUNT(Id) totalCount
            FROM License_Application__c
            GROUP BY Application_Type__c
        ];
    }

    public static List<License_Application__c> getApplicationsCreatedInLastNDays(Integer daysBack) {
        DateTime startDate = System.now().addDays(-daysBack);
        return [
            SELECT Id, Applicant_Name__c, Contact_Email__c, Application_Type__c, Status__c, CreatedDate
            FROM License_Application__c
            WHERE CreatedDate >= :startDate
        ];
    }
}