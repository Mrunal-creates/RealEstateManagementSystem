public class OfferTriggerHandler {

    public static void validateOffers(
        List<Offer__c> offers
    ) {

        Set<Id> propertyIds = new Set<Id>();

        for (Offer__c offer : offers) {

            if (offer.Property__c != null) {
                propertyIds.add(offer.Property__c);
            }

        }

        Map<Id, Property__c> properties =
            new Map<Id, Property__c>([
                SELECT Id, Price__c, Status__c
                FROM Property__c
                WHERE Id IN :propertyIds
            ]);

        for (Offer__c offer : offers) {

            if (offer.Property__c == null) {
                offer.addError(
                    'Please select a property.'
                );
                continue;
            }

            Property__c propertyRecord =
                properties.get(offer.Property__c);

            if (propertyRecord == null) {
                offer.addError(
                    'Selected property does not exist.'
                );
                continue;
            }

            if (
                offer.Offer_Amount__c == null ||
                offer.Offer_Amount__c <= 0
            ) {
                offer.addError(
                    'Offer amount must be greater than zero.'
                );
                continue;
            }

            if (
                propertyRecord.Status__c != 'Available'
            ) {
                offer.addError(
                    'Offers can only be created for available properties.'
                );
                continue;
            }

            Decimal maximumOffer =
                propertyRecord.Price__c * 1.10;

            if (
                offer.Offer_Amount__c > maximumOffer
            ) {
                offer.addError(
                    'Offer cannot exceed 110% of asking price.'
                );
            }
        }
    }

    public static void handleOfferUpdates(
        List<Offer__c> newOffers,
        Map<Id, Offer__c> oldMap
    ) {

        Set<Id> acceptedPropertyIds =
            new Set<Id>();

        for (Offer__c offer : newOffers) {

            Offer__c oldOffer =
                oldMap.get(offer.Id);

            if (
                offer.Status__c == 'Accepted' &&
                oldOffer.Status__c != 'Accepted'
            ) {

                acceptedPropertyIds.add(
                    offer.Property__c
                );
            }
        }

        if (acceptedPropertyIds.isEmpty()) {
            return;
        }

        Map<Id, Integer> acceptedCounts =
            new Map<Id, Integer>();

        for (AggregateResult result : [
            SELECT Property__c propertyId,
                   COUNT(Id) total
            FROM Offer__c
            WHERE Property__c IN :acceptedPropertyIds
            AND Status__c = 'Accepted'
            GROUP BY Property__c
        ]) {

            acceptedCounts.put(
                (Id) result.get('propertyId'),
                (Integer) result.get('total')
            );
        }

        for (Offer__c offer : newOffers) {

            if (
                offer.Status__c == 'Accepted' &&
                acceptedCounts.containsKey(
                    offer.Property__c
                ) &&
                acceptedCounts.get(
                    offer.Property__c
                ) > 1
            ) {

                offer.addError(
                    'Another offer has already been accepted for this property.'
                );
            }
        }
    }
}