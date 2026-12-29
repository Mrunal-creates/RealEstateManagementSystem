@IsTest
private class OfferTriggerTest {

    @IsTest
    static void testValidOffer() {

        Property__c property =
            TestDataFactory.createProperty();

        Buyer__c buyer =
            TestDataFactory.createBuyer();

        Offer__c offer = new Offer__c(
            Property__c = property.Id,
            Buyer__c = buyer.Id,
            Offer_Amount__c = 4500000,
            Status__c = 'Submitted',
            Expiry_Date__c = Date.today().addDays(10)
        );

        Test.startTest();

        insert offer;

        Test.stopTest();

        System.assertNotEquals(
            null,
            offer.Id
        );
    }

    @IsTest
    static void testInvalidOffer() {

        Property__c property =
            TestDataFactory.createProperty();

        Buyer__c buyer =
            TestDataFactory.createBuyer();

        Offer__c offer = new Offer__c(
            Property__c = property.Id,
            Buyer__c = buyer.Id,
            Offer_Amount__c = 6000000,
            Status__c = 'Submitted',
            Expiry_Date__c = Date.today().addDays(10)
        );

        Test.startTest();

        try {

            insert offer;

            System.assert(
                false,
                'Expected validation failure.'
            );

        } catch (Exception caughtException) {

            System.assertNotEquals(null, caughtException);
        }

        Test.stopTest();
    }

    @IsTest
    static void testBulkOffers() {

        Property__c property =
            TestDataFactory.createProperty();

        Buyer__c buyer =
            TestDataFactory.createBuyer();

        List<Offer__c> offers =
            new List<Offer__c>();

        for (Integer i = 0; i < 200; i++) {

            offers.add(
                new Offer__c(
                    Property__c = property.Id,
                    Buyer__c = buyer.Id,
                    Offer_Amount__c = 4000000,
                    Status__c = 'Submitted',
                    Expiry_Date__c =
                        Date.today().addDays(10)
                )
            );
        }

        Test.startTest();

        insert offers;

        Test.stopTest();

        System.assertEquals(
            200,
            [
                SELECT COUNT()
                FROM Offer__c
                WHERE Property__c = :property.Id
            ]
        );
    }
}