public with sharing class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties() {

        return [
            SELECT Id,
                   Name,
                   Property_Type__c,
                   Price__c,
                   Status__c,
                   Area__c,
                   City__c,
                   Bedrooms__c,
                   Bathrooms__c,
                   Image_URL__c,
                   Description__c
            FROM Property__c
            WHERE Active_Listing__c = true
            AND Status__c = 'Available'
            ORDER BY CreatedDate DESC
        ];
    }

    @AuraEnabled
    public static Id bookVisit(
        Id propertyId,
        DateTime visitDate
    ) {

        if (propertyId == null || visitDate == null) {
            throw new AuraHandledException(
                'Property and visit date are required.'
            );
        }

        if (visitDate <= System.now()) {
            throw new AuraHandledException(
                'Visit date must be in the future.'
            );
        }

        Property_Visit__c visit = new Property_Visit__c(
            Property__c = propertyId,
            Visit_Date__c = visitDate,
            Visit_Status__c = 'Requested'
        );

        insert visit;

        return visit.Id;
    }
}