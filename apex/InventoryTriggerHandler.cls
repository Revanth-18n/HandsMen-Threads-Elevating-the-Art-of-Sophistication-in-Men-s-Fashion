public class InventoryTriggerHandler {

    private static Boolean isExecuting = false;

    public static void deductStock(List<HandsMen_Product__c> newProducts, Map<Id, HandsMen_Product__c> oldProductMap) {
        Set<Id> productIds = new Set<Id>();
        Set<Id> orderIds = new Set<Id>();

        for (HandsMen_Product__c prod : newProducts) {
            if (prod.Order__c != null) {
                if (oldProductMap == null) {
                    productIds.add(prod.Id);
                    orderIds.add(prod.Order__c);
                } else {
                    HandsMen_Product__c oldProd = oldProductMap.get(prod.Id);
                    if (oldProd != null && oldProd.Order__c != prod.Order__c) {
                        productIds.add(prod.Id);
                        orderIds.add(prod.Order__c);
                    }
                }
            }
        }

        if (productIds.isEmpty() || orderIds.isEmpty()) {
            return;
        }

        Map<Id, HandsMen_Order__c> orderMap = new Map<Id, HandsMen_Order__c>(
            [SELECT Id, Quantity__c, Status__c
             FROM HandsMen_Order__c
             WHERE Id IN :orderIds]
        );

        Map<Id, Inventory__c> inventoryByProduct = new Map<Id, Inventory__c>();
        for (Inventory__c inv : [
            SELECT Id, Product__c, Stock_Quantity__c
            FROM Inventory__c
            WHERE Product__c IN :productIds
        ]) {
            if (!inventoryByProduct.containsKey(inv.Product__c)) {
                inventoryByProduct.put(inv.Product__c, inv);
            }
        }

        List<Inventory__c> inventoriesToUpdate = new List<Inventory__c>();

        for (HandsMen_Product__c prod : newProducts) {
            HandsMen_Order__c ord = orderMap.get(prod.Order__c);
            Inventory__c inv = inventoryByProduct.get(prod.Id);

            if (ord == null || inv == null || ord.Status__c == 'Rejection') {
                continue;
            }

            Decimal orderQty = ord.Quantity__c != null ? ord.Quantity__c : 0;
            Decimal currentStock = inv.Stock_Quantity__c != null ? inv.Stock_Quantity__c : 0;
            Decimal updatedStock = currentStock - orderQty;

            if (updatedStock < 0) {
                prod.addError('Insufficient stock available in inventory for this order.');
            } else {
                inv.Stock_Quantity__c = updatedStock;
                inventoriesToUpdate.add(inv);
            }
        }

        if (!inventoriesToUpdate.isEmpty()) {
            update inventoriesToUpdate;
        }
    }

    public static void deductStockFromInventory(List<Inventory__c> newInventories, Map<Id, Inventory__c> oldInventoryMap) {
        if (isExecuting) {
            return;
        }
        isExecuting = true;

        try {
            Set<Id> productIds = new Set<Id>();

            for (Inventory__c inv : newInventories) {
                if (inv.Product__c != null && inv.Stock_Quantity__c != null) {
                    if (oldInventoryMap == null) {
                        productIds.add(inv.Product__c);
                    } else {
                        Inventory__c oldInv = oldInventoryMap.get(inv.Id);
                        if (oldInv != null && oldInv.Stock_Quantity__c != inv.Stock_Quantity__c) {
                            productIds.add(inv.Product__c);
                        }
                    }
                }
            }

            if (productIds.isEmpty()) {
                return;
            }

            Map<Id, HandsMen_Product__c> productMap = new Map<Id, HandsMen_Product__c>(
                [SELECT Id, Order__c, Order__r.Quantity__c, Order__r.Status__c
                 FROM HandsMen_Product__c
                 WHERE Id IN :productIds
                   AND Order__c != null]
            );

            List<Inventory__c> inventoriesToUpdate = new List<Inventory__c>();

            for (Inventory__c inv : newInventories) {
                HandsMen_Product__c prod = productMap.get(inv.Product__c);
                if (prod == null || prod.Order__r == null || prod.Order__r.Status__c == 'Rejection') {
                    continue;
                }

                Decimal orderQty = prod.Order__r.Quantity__c != null ? prod.Order__r.Quantity__c : 0;
                Decimal currentStock = inv.Stock_Quantity__c != null ? inv.Stock_Quantity__c : 0;
                Decimal updatedStock = currentStock - orderQty;

                if (updatedStock < 0) {
                    inv.addError('Insufficient stock available in inventory for this order.');
                } else if (updatedStock != currentStock) {
                    inventoriesToUpdate.add(new Inventory__c(
                        Id = inv.Id,
                        Stock_Quantity__c = updatedStock
                    ));
                }
            }

            if (!inventoriesToUpdate.isEmpty()) {
                update inventoriesToUpdate;
            }
        } finally {
            isExecuting = false;
        }
    }
}
