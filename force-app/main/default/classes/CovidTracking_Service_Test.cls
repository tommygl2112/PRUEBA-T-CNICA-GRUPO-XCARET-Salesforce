@isTest
private class CovidTracking_Service_Test {
    
    private class CovidTrackingMock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest req){
            HttpResponse res = new HttpResponse();

            res.setHeader('Content-Type', 'application/json');
            res.setBody(
                '[' +
                '{"date":20210307,"states":56,"positive":28756489,"negative":74582825,"pending":11808,"hospitalizedCurrently":40199,"hospitalizedCumulative":776361,"inIcuCurrently":8134,"inIcuCumulative":45475,"onVentilatorCurrently":2802,"onVentilatorCumulative":4281,"dateChecked":"2021-03-07T24:00:00Z","death":515151,"hospitalized":776361,"totalTestResults":363825123,"lastModified":"2021-03-07T24:00:00Z","recovered":null,"total":0,"posNeg":0,"deathIncrease":842,"hospitalizedIncrease":726,"negativeIncrease":131835,"positiveIncrease":41835,"totalTestResultsIncrease":1170059,"hash":"a80d0063822e251249fd9a44730c49cb23defd83"},' +
                '{"date":20210306,"states":56,"positive":28714654,"negative":74450990,"pending":11783,"hospitalizedCurrently":41401,"hospitalizedCumulative":775635,"inIcuCurrently":8409,"inIcuCumulative":45453,"onVentilatorCurrently":2811,"onVentilatorCumulative":4280,"dateChecked":"2021-03-06T24:00:00Z","death":514309,"hospitalized":775635,"totalTestResults":362655064,"lastModified":"2021-03-06T24:00:00Z","recovered":null,"total":0,"posNeg":0,"deathIncrease":1680,"hospitalizedIncrease":503,"negativeIncrease":143835,"positiveIncrease":60015,"totalTestResultsIncrease":1430992,"hash":"dae5e558c24adb86686bbd58c08cce5f610b8bb0"}' +
                ']'
            );
            res.setStatusCode(200);

            return res;
        }
    }

    @IsTest
    static void getData_Test(){
        Test.setMock(HttpCalloutMock.class, new CovidTrackingMock());

        Test.StartTest();
        CovidTracking_Service.getData();
        Test.StopTest();

        List<covid_tracking__c> covidTrackingList = [
            SELECT Id
            FROM covid_tracking__c
            ORDER BY dateChecked__c DESC
            LIMIT 2
        ];

        System.assertEquals(2, covidTrackingList.size());
    }
}