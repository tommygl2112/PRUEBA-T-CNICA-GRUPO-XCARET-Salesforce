public with sharing class CovidTracking_Service {
    private static String covidTrackingNC = 'callout:covid_tracking_nc';

    public static void getData() {
        String path = '/v1/us/daily.json';
        String endpoint = covidTrackingNC + path;

        Http http = new Http();
        HttpRequest req = new HttpRequest();

        req.setEndPoint(endpoint);
        req.setMethod('GET');
        req.setHeader('Content-Type', 'application/json');
        req.setHeader('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0');

        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            List<Object> responseData = (List<Object>) JSON.deserializeUntyped(res.getBody());
            List<covid_tracking__c> covidTrackingList = new List<covid_tracking__c>();

            for (Object obj : responseData) {
                Map<String, Object> row = (Map<String, Object>) obj;

                covid_tracking__c ct = new covid_tracking__c(
                    dateChecked__c = Date.valueOf(((String)row.get('dateChecked')).substring(0,10)),
                    positive__c = (Decimal)row.get('positive'),
                    negative__c = (Decimal)row.get('negative'),
                    hospitalizedCurrently__c = (Decimal)row.get('hospitalizedCurrently')
                );

                covidTrackingList.add(ct);
            }

            if (!covidTrackingList.isEmpty()) {
                Database.Insert(covidTrackingList, false);    
            }

        } else {
            System.debug(res.getStatusCode());
        }
    }
}