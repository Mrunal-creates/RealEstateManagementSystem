public with sharing class OfferController {

    @AuraEnabled(cacheable=true)
    public static List<Offer__c> getOffers(
        Id propertyId
    ) {

        return [
            SELECT Id,
                   Name,
                   Buyer__r.Name,
                   Offer_Amount__c,
                   Status__c,
                   Expiry_Date__c
            FROM Offer__c
            WHERE Property__c = :propertyId
            ORDER BY CreatedDate DESC
        ];
    }

    @AuraEnabled
    public static void updateOfferStatus(
        Id offerId,
        String newStatus
    ) {

        if (
            newStatus != 'Accepted' &&
            newStatus != 'Rejected'
        ) {

            throw new AuraHandledException(
                'Invalid offer status.'
            );
        }

        Offer__c offer = [
            SELECT Id, Status__c
            FROM Offer__c
            WHERE Id = :offerId
            LIMIT 1
            FOR UPDATE
        ];

        offer.Status__c = newStatus;

        update offer;
    }
}