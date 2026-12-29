global class ExpiredOfferChecker
implements Schedulable {

    global void execute(
        SchedulableContext context
    ) {

        List<Offer__c> expiredOffers = [
            SELECT Id, Status__c, Expiry_Date__c
            FROM Offer__c
            WHERE Expiry_Date__c < TODAY
            AND Status__c IN (
                'Submitted',
                'Countered'
            )
        ];

        for (Offer__c offer : expiredOffers) {
            offer.Status__c = 'Expired';
        }

        if (!expiredOffers.isEmpty()) {
            update expiredOffers;
        }
    }
}