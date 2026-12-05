trigger CustomerLoyaltyTrigger on HandsMen_Customer__c (after insert, after update) {
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        CustomerLoyaltyHandler.updateLoyaltyStatusFromCustomer(Trigger.new, Trigger.oldMap);
    }
}
