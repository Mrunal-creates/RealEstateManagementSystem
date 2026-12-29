public class DealService {

    public static void closeDeal(Id dealId) {

        Deal__c deal = [
            SELECT Id,
                   Property__c,
                   Sale_Price__c,
                   Commission__c,
                   Deal_Status__c,
                   Agent__c
            FROM Deal__c
            WHERE Id = :dealId
            LIMIT 1
            FOR UPDATE
        ];

        if (deal.Deal_Status__c == 'Closed') {
            return;
        }

        Agent__c agent = [
            SELECT Id, Tier__c
            FROM Agent__c
            WHERE User__c = :deal.Agent__c
            LIMIT 1
        ];

        Decimal commission =
            CommissionCalculator.calculateCommission(
                deal.Sale_Price__c,
                agent.Tier__c
            );

        deal.Commission__c = commission;
        deal.Deal_Status__c = 'Closed';
        deal.Close_Date__c = Date.today();

        update deal;

        update new Property__c(
            Id = deal.Property__c,
            Status__c = 'Sold',
            Active_Listing__c = false
        );
    }
}