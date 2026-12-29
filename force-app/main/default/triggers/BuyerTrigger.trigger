trigger BuyerTrigger on Buyer__c (
    before insert
) {

    if (Trigger.isBefore && Trigger.isInsert) {

        PropertyAssignmentService.assignBuyers(
            Trigger.new
        );
    }
}