public class PropertyValuationCallout {

    public class ValuationResponse {
        public Decimal estimatedValue;
    }

    @future(callout=true)
    public static void fetchValuation(
        Id propertyId
    ) {

        Property__c propertyRecord = [
            SELECT Id, Area__c, Property_Type__c
            FROM Property__c
            WHERE Id = :propertyId
            LIMIT 1
        ];

        HttpRequest request = new HttpRequest();

        request.setEndpoint(
            'callout:PropertyValuationAPI/valuation?area=' +
            EncodingUtil.urlEncode(
                propertyRecord.Area__c,
                'UTF-8'
            )
        );

        request.setMethod('GET');

        request.setTimeout(120000);

        Http http = new Http();

        HttpResponse response =
            http.send(request);

        if (response.getStatusCode() == 200) {

            ValuationResponse result =
                (ValuationResponse) JSON.deserialize(
                    response.getBody(),
                    ValuationResponse.class
                );

            if (result.estimatedValue != null) {

                update new Property__c(
                    Id = propertyId,
                    Estimated_Value__c =
                        result.estimatedValue
                );
            }
        }
        else {

            System.debug(
                'Valuation API failed: ' +
                response.getStatusCode()
            );
        }
    }
}