public with sharing class CovidTracking_Handler {
    @TestVisible
    public static Boolean throwExeption = false;
    
    @AuraEnabled(cacheable=true)
    public static List<covid_tracking__c> getCovidTrackingData(){

        try {
            if (Test.isRunningTest() && throwExeption) {
                throw new QueryException('Forced'); 
            }

            List<covid_tracking__c> covidTrackingList = [
                SELECT Id, dateChecked__c, positive__c, negative__c, hospitalizedCurrently__c
                FROM covid_tracking__c
                ORDER BY dateChecked__c DESC
                LIMIT 50000
            ];

            return covidTrackingList;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static void deleteRowRecord(Id rowItem){
        try {
            covid_tracking__c row = [SELECT Id FROM covid_tracking__c WHERE Id = :rowItem LIMIT 1];
            delete row;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}