public class CustomerLoyaltyHandler {

    private static Boolean isExecuting = false;

    public static void updateLoyaltyStatusFromCustomer(List<HandsMen_Customer__c> newCustomers, Map<Id, HandsMen_Customer__c> oldCustomerMap) {
        if (isExecuting) {
            return;
        }
        isExecuting = true;

        try {
            Set<Id> customerIds = new Set<Id>();

            for (HandsMen_Customer__c cust : newCustomers) {
                if (oldCustomerMap == null) {
                    customerIds.add(cust.Id);
                } else {
                    HandsMen_Customer__c oldCust = oldCustomerMap.get(cust.Id);
                    if (oldCust != null && oldCust.Total_Purchases__c != cust.Total_Purchases__c) {
                        customerIds.add(cust.Id);
                    }
                }
            }

            if (customerIds.isEmpty()) {
                return;
            }

            Map<Id, Decimal> spendByCustomer = new Map<Id, Decimal>();
            for (Id custId : customerIds) {
                spendByCustomer.put(custId, 0);
            }

            for (AggregateResult ar : [
                SELECT Customer__c custId, SUM(Total_Amount__c) totalSpend
                FROM HandsMen_Order__c
                WHERE Customer__c IN :customerIds
                  AND Status__c != 'Rejection'
                GROUP BY Customer__c
            ]) {
                Id custId = (Id) ar.get('custId');
                Decimal totalSpend = (Decimal) ar.get('totalSpend');
                spendByCustomer.put(custId, totalSpend != null ? totalSpend : 0);
            }

            List<HandsMen_Customer__c> customersToUpdate = new List<HandsMen_Customer__c>();

            for (HandsMen_Customer__c cust : newCustomers) {
                Decimal totalSpend = spendByCustomer.containsKey(cust.Id) ? spendByCustomer.get(cust.Id) : 0;
                if (totalSpend == 0 && cust.Total_Purchases__c != null && cust.Total_Purchases__c > 0) {
                    totalSpend = cust.Total_Purchases__c;
                }

                String newTier;
                if (totalSpend >= 50000) {
                    newTier = 'Platinum';
                } else if (totalSpend >= 20000) {
                    newTier = 'Gold';
                } else {
                    newTier = 'Silver';
                }

                if (cust.Loyalty_Status__c != newTier || cust.Total_Purchases__c != totalSpend) {
                    customersToUpdate.add(new HandsMen_Customer__c(
                        Id = cust.Id,
                        Total_Purchases__c = totalSpend,
                        Loyalty_Status__c = newTier
                    ));
                }
            }

            if (!customersToUpdate.isEmpty()) {
                update customersToUpdate;
            }
        } finally {
            isExecuting = false;
        }
    }

    public static void updateLoyaltyStatus(List<HandsMen_Order__c> newOrders, Map<Id, HandsMen_Order__c> oldOrderMap) {
        if (isExecuting) {
            return;
        }
        isExecuting = true;

        try {
            Set<Id> customerIds = new Set<Id>();

            for (HandsMen_Order__c ord : newOrders) {
                if (ord.Customer__c != null) {
                    if (oldOrderMap == null) {
                        customerIds.add(ord.Customer__c);
                    } else {
                        HandsMen_Order__c oldOrd = oldOrderMap.get(ord.Id);
                        if (oldOrd != null &&
                            (oldOrd.Total_Amount__c != ord.Total_Amount__c ||
                             oldOrd.Status__c != ord.Status__c ||
                             oldOrd.Customer__c != ord.Customer__c)) {
                            customerIds.add(ord.Customer__c);
                            if (oldOrd.Customer__c != null) {
                                customerIds.add(oldOrd.Customer__c);
                            }
                        }
                    }
                }
            }

            if (customerIds.isEmpty()) {
                return;
            }

            Map<Id, Decimal> spendByCustomer = new Map<Id, Decimal>();
            for (Id custId : customerIds) {
                spendByCustomer.put(custId, 0);
            }

            for (AggregateResult ar : [
                SELECT Customer__c custId, SUM(Total_Amount__c) totalSpend
                FROM HandsMen_Order__c
                WHERE Customer__c IN :customerIds
                  AND Status__c != 'Rejection'
                GROUP BY Customer__c
            ]) {
                Id custId = (Id) ar.get('custId');
                Decimal totalSpend = (Decimal) ar.get('totalSpend');
                spendByCustomer.put(custId, totalSpend != null ? totalSpend : 0);
            }

            Map<Id, HandsMen_Customer__c> customerMap = new Map<Id, HandsMen_Customer__c>(
                [SELECT Id, Loyalty_Status__c, Total_Purchases__c
                 FROM HandsMen_Customer__c
                 WHERE Id IN :customerIds]
            );

            List<HandsMen_Customer__c> customersToUpdate = new List<HandsMen_Customer__c>();

            for (Id custId : customerIds) {
                HandsMen_Customer__c cust = customerMap.get(custId);
                if (cust == null) {
                    continue;
                }

                Decimal totalSpend = spendByCustomer.get(custId);
                String newTier;

                if (totalSpend >= 50000) {
                    newTier = 'Platinum';
                } else if (totalSpend >= 20000) {
                    newTier = 'Gold';
                } else {
                    newTier = 'Silver';
                }

                cust.Total_Purchases__c = totalSpend;
                cust.Loyalty_Status__c = newTier;
                customersToUpdate.add(cust);
            }

            if (!customersToUpdate.isEmpty()) {
                update customersToUpdate;
            }
        } finally {
            isExecuting = false;
        }
    }
}
