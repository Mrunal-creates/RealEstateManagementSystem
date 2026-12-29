@IsTest
private class PropertyValuationCalloutTest {

    private class ValuationMock
    implements HttpCalloutMock {

        public HTTPResponse respond(
            HTTPRequest request
        ) {

            HttpResponse response =
                new HttpResponse();

            response.setStatusCode(200);

            response.setBody(
                '{"estimatedValue":7500000}'
            );

            return response;
        }
    }

    @IsTest
    static void testValuationCallout() {

        Property__c property =
            TestDataFactory.createProperty();

        Test.setMock(
            HttpCalloutMock.class,
            new ValuationMock()
        );

        Test.startTest();

        PropertyValuationCallout.fetchValuation(
            property.Id
        );

        Test.stopTest();

        Property__c updatedProperty = [
            SELECT Estimated_Value__c
            FROM Property__c
            WHERE Id = :property.Id
        ];

        System.assertEquals(
            7500000,
            updatedProperty.Estimated_Value__c
        );
    }
}