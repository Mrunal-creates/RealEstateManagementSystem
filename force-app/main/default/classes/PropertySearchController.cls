public with sharing class PropertySearchController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> searchProperties(
        String area,
        String propertyType,
        Decimal minPrice,
        Decimal maxPrice
    ) {

        String query =
            'SELECT Id, Name, Property_Type__c, Price__c, ' +
            'Status__c, Area__c, City__c, ' +
            'Image_URL__c, Description__c ' +
            'FROM Property__c ' +
            'WHERE Active_Listing__c = true ' +
            'AND Status__c = \'Available\'';

        if (String.isNotBlank(area)) {

            query +=
                ' AND Area__c LIKE \'%' +
                String.escapeSingleQuotes(area) +
                '%\'';
        }

        if (String.isNotBlank(propertyType)) {

            query +=
                ' AND Property_Type__c = \'' +
                String.escapeSingleQuotes(propertyType) +
                '\'';
        }

        if (minPrice != null) {

            query += ' AND Price__c >= ' + minPrice;
        }

        if (maxPrice != null) {

            query += ' AND Price__c <= ' + maxPrice;
        }

        query += ' ORDER BY CreatedDate DESC LIMIT 200';

        return Database.query(query);
    }
}