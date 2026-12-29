global class AgentPerformanceReport
implements Database.Batchable<SObject> {

    global Database.QueryLocator start(
        Database.BatchableContext context
    ) {

        return Database.getQueryLocator([
            SELECT Id, User__c
            FROM Agent__c
            WHERE Active__c = true
        ]);
    }

    global void execute(
        Database.BatchableContext context,
        List<Agent__c> agents
    ) {

        Set<Id> userIds = new Set<Id>();

        Map<Id, Agent__c> agentMap =
            new Map<Id, Agent__c>();

        for (Agent__c agent : agents) {

            userIds.add(agent.User__c);
            agentMap.put(agent.User__c, agent);
        }

        Map<Id, Decimal> revenueMap =
            new Map<Id, Decimal>();

        Map<Id, Integer> dealCountMap =
            new Map<Id, Integer>();

        for (AggregateResult result : [
            SELECT Agent__c agentId,
                   SUM(Sale_Price__c) revenue,
                   COUNT(Id) total
            FROM Deal__c
            WHERE Agent__c IN :userIds
            AND Deal_Status__c = 'Closed'
            GROUP BY Agent__c
        ]) {

            Id agentId = (Id) result.get('agentId');

            revenueMap.put(
                agentId,
                (Decimal) result.get('revenue')
            );

            dealCountMap.put(
                agentId,
                (Integer) result.get('total')
            );
        }

        List<Agent__c> updates =
            new List<Agent__c>();

        for (Id userId : agentMap.keySet()) {

            Agent__c agent = agentMap.get(userId);

            agent.Monthly_Sales__c =
                revenueMap.containsKey(userId)
                ? revenueMap.get(userId)
                : 0;

            agent.Total_Deals__c =
                dealCountMap.containsKey(userId)
                ? dealCountMap.get(userId)
                : 0;

            updates.add(agent);
        }

        if (!updates.isEmpty()) {
            update updates;
        }
    }

    global void finish(
        Database.BatchableContext context
    ) {

        System.debug(
            'Agent performance report completed.'
        );
    }
}