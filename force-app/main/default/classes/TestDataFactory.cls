@IsTest
public class TestDataFactory {

    public static Property__c createProperty() {

        Property__c property = new Property__c(
            Name = 'Test Property',
            Property_Type__c = 'Residential',
            Price__c = 5000000,
            Status__c = 'Available',
            Area__c = 'Pune',
            City__c = 'Pune',
            Address__c = 'Test Address',
            Active_Listing__c = true
        );

        insert property;

        return property;
    }

    public static Buyer__c createBuyer() {

        Buyer__c buyer = new Buyer__c(
            Name = 'Test Buyer',
            Budget__c = 6000000,
            Preferred_Area__c = 'Pune',
            Lead_Source__c = 'Website',
            Buyer_Status__c = 'New'
        );

        insert buyer;

        return buyer;
    }

    public static Deal__c createDeal(
        Id propertyId,
        Id agentUserId
    ) {

        Deal__c deal = new Deal__c(
            Property__c = propertyId,
            Agent__c = agentUserId,
            Sale_Price__c = 5000000,
            Asking_Price__c = 5500000,
            Deal_Status__c = 'Draft'
        );

        insert deal;

        return deal;
    }
}