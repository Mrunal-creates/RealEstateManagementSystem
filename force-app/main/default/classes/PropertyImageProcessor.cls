public class PropertyImageProcessor
implements Queueable {

    private Set<Id> propertyIds;

    public PropertyImageProcessor(
        Set<Id> propertyIds
    ) {

        this.propertyIds = propertyIds;
    }

    public void execute(
        QueueableContext context
    ) {

        List<Property__c> properties = [
            SELECT Id, Image_URL__c
            FROM Property__c
            WHERE Id IN :propertyIds
        ];

        List<Property__c> updates =
            new List<Property__c>();

        for (Property__c property : properties) {

            if (
                String.isNotBlank(
                    property.Image_URL__c
                )
            ) {

                Boolean validUrl =
                    property.Image_URL__c
                    .startsWith('https://');

                if (!validUrl) {

                    property.Image_URL__c = null;
                    updates.add(property);
                }
            }
        }

        if (!updates.isEmpty()) {
            update updates;
        }
    }
}