public with sharing class AgentDashboardController {

    public class DashboardData {

        @AuraEnabled
        public Decimal totalCommission;

        @AuraEnabled
        public Decimal totalRevenue;

        @AuraEnabled
        public Integer totalDeals;

        @AuraEnabled
        public Integer totalVisits;
    }

    @AuraEnabled(cacheable=true)
    public static DashboardData getDashboard() {

        Id currentUserId = UserInfo.getUserId();

        DashboardData data = new DashboardData();

        AggregateResult[] deals = [
            SELECT SUM(Commission__c) commission,
                   SUM(Sale_Price__c) revenue,
                   COUNT(Id) total
            FROM Deal__c
            WHERE Agent__c = :currentUserId
            AND Deal_Status__c = 'Closed'
        ];

        AggregateResult result = deals[0];

        data.totalCommission =
            (Decimal) result.get('commission');

        data.totalRevenue =
            (Decimal) result.get('revenue');

        data.totalDeals =
            (Integer) result.get('total');

        data.totalVisits = [
            SELECT COUNT()
            FROM Property_Visit__c
            WHERE Property__r.Agent__c = :currentUserId
        ];

        return data;
    }
}