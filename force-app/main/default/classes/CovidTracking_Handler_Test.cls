@isTest
private class CovidTracking_Handler_Test {
    @TestSetup
    static void makeData(){
        List<covid_tracking__c> covidTrackingList = new List<covid_tracking__c>();
        
        covid_tracking__c ct1 = new covid_tracking__c(
            dateChecked__c = Date.today()
        );
        covidTrackingList.add(ct1);

        covid_tracking__c ct2 = new covid_tracking__c(
            dateChecked__c = Date.today()
        );
        covidTrackingList.add(ct2);

        insert covidTrackingList;
    }

    @IsTest
    static void getCovidTrackingData_Test(){
        Test.StartTest();
        List<covid_tracking__c> covidTrackingList = CovidTracking_Handler.getCovidTrackingData();
        Test.StopTest();

        System.assertEquals(2, covidTrackingList.size());
    }

    @IsTest
    static void getCovidTrackingData_Catch_Test(){
        CovidTracking_Handler.throwExeption = true;

        Test.StartTest();
        try {
            List<covid_tracking__c> covidTrackingList = CovidTracking_Handler.getCovidTrackingData();
            System.assertEquals(2, covidTrackingList.size(), 'Should be an exception');
        } catch (Exception e) {
            System.assertNotEquals(null, e.getMessage());
        }
        Test.StopTest();
    }

    @IsTest
    static void deleteRowRecord_Test(){
        covid_tracking__c covidTracking = [
            SELECT Id
            FROM covid_tracking__c
            LIMIT 1
        ];

        Test.StartTest();
        CovidTracking_Handler.deleteRowRecord(covidTracking.Id);
        Test.StopTest();

        List<covid_tracking__c> covidTracking2 = [
            SELECT Id
            FROM covid_tracking__c
            LIMIT 2
        ];

        System.assertEquals(1, covidTracking2.size());
    }

    @IsTest
    static void deleteRowRecord_Catch_Test() {
        covid_tracking__c ct = [
            SELECT Id
            FROM covid_tracking__c
            LIMIT 1
        ];
        Id ctId = ct.Id;
        delete ct;

        Test.StartTest();
        try {
            CovidTracking_Handler.deleteRowRecord(ctId);
            System.assert(false, 'Should be an exception');
        } catch (Exception e) {
            System.assertNotEquals(null, e.getMessage());
        }
        Test.StopTest();
    }
}