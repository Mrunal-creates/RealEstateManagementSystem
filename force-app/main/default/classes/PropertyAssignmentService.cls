public class PropertyAssignmentService {

    public static void assignBuyers(
        List<Buyer__c> buyers
    ) {

        Set<String> territories =
            new Set<String>();

        for (Buyer__c buyer : buyers) {

            if (
                String.isNotBlank(
                    buyer.Preferred_Area__c
                )
            ) {
                territories.add(
                    buyer.Preferred_Area__c
                );
            }
        }

        if (territories.isEmpty()) {
            return;
        }

        List<Agent__c> agents = [
            SELECT Id, User__c, Territory__c,
                   Active__c
            FROM Agent__c
            WHERE Active__c = true
            AND Territory__c IN :territories
            AND User__c != null
        ];

        if (agents.isEmpty()) {
            return;
        }

        Set<Id> userIds = new Set<Id>();

        for (Agent__c agent : agents) {
            userIds.add(agent.User__c);
        }

        Map<Id, Integer> workload =
            new Map<Id, Integer>();

        for (Id userId : userIds) {
            workload.put(userId, 0);
        }

        for (AggregateResult result : [
            SELECT Assigned_Agent__c agentId,
                   COUNT(Id) total
            FROM Buyer__c
            WHERE Assigned_Agent__c IN :userIds
            AND Buyer_Status__c != 'Closed'
            GROUP BY Assigned_Agent__c
        ]) {

            workload.put(
                (Id) result.get('agentId'),
                (Integer) result.get('total')
            );
        }

        for (Buyer__c buyer : buyers) {

            Agent__c selectedAgent = null;
            Integer minimumLoad = 2147483647;

            for (Agent__c agent : agents) {

                if (
                    agent.Territory__c ==
                    buyer.Preferred_Area__c
                ) {

                    Integer currentLoad =
                        workload.containsKey(agent.User__c)
                        ? workload.get(agent.User__c)
                        : 0;

                    if (currentLoad < minimumLoad) {

                        minimumLoad = currentLoad;
                        selectedAgent = agent;
                    }
                }
            }

            if (selectedAgent != null) {

                buyer.Assigned_Agent__c =
                    selectedAgent.User__c;

                workload.put(
                    selectedAgent.User__c,
                    minimumLoad + 1
                );
            }
        }
    }
}