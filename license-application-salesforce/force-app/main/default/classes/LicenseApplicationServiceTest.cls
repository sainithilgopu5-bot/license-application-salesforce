@IsTest
private class LicenseApplicationServiceTest {

    @TestSetup
    static void setupData() {
        insert new List<License_Application__c>{
            new License_Application__c(
                Applicant_Name__c = 'John Smith',
                Contact_Email__c = 'john@example.com',
                Application_Type__c = 'RN',
                Status__c = 'Submitted',
                Submitted_Date__c = Date.today()
            ),
            new License_Application__c(
                Applicant_Name__c = 'Mary Jones',
                Contact_Email__c = 'mary@example.com',
                Application_Type__c = 'LPN',
                Status__c = 'Submitted',
                Submitted_Date__c = Date.today()
            ),
            new License_Application__c(
                Applicant_Name__c = 'Alex Brown',
                Contact_Email__c = 'alex@example.com',
                Application_Type__c = 'Other',
                Status__c = 'Draft'
            )
        };
    }

    @IsTest
    static void testGetSubmittedApplications() {
        List<License_Application__c> results = LicenseApplicationService.getSubmittedApplications();
        System.assertEquals(2, results.size());
    }

    @IsTest
    static void testGetCountByApplicationType() {
        List<AggregateResult> results = LicenseApplicationService.getCountByApplicationType();
        System.assert(results.size() > 0);
    }

    @IsTest
    static void testGetApplicationsCreatedInLastNDays() {
        List<License_Application__c> results = LicenseApplicationService.getApplicationsCreatedInLastNDays(7);
        System.assertEquals(3, results.size());
    }
}