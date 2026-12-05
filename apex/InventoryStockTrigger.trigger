trigger InventoryStockTrigger on Inventory__c (after insert, after update) {
    if (Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        InventoryTriggerHandler.deductStockFromInventory(Trigger.new, Trigger.oldMap);
    }
}
