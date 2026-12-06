global class VehicleOrderBatch implements Database.Batchable<Vehicle_Order__c> {

    // STEP 1: Start Method
    global Iterable<Vehicle_Order__c> start(Database.BatchableContext bc) {

        return [
            SELECT Id, Status__c, Vehicle__c
            FROM Vehicle_Order__c
            WHERE Status__c = 'Pending'
        ];
    }

    // STEP 2: Execute Method
    global void execute(
        Database.BatchableContext bc,
        List<Vehicle_Order__c> orderList
    ) {

        Set<Id> vehicleIds = new Set<Id>();

        for (Vehicle_Order__c order : orderList) {

            if (order.Vehicle__c != null) {
                vehicleIds.add(order.Vehicle__c);
            }
        }

        if (vehicleIds.isEmpty()) {
            return;
        }

        // STEP 3: Get Vehicle Stock
        Map<Id, Vehicle__c> vehicleStockMap =
            new Map<Id, Vehicle__c>([
                SELECT Id, Stock_Quantity__c
                FROM Vehicle__c
                WHERE Id IN :vehicleIds
            ]);

        List<Vehicle_Order__c> ordersToUpdate =
            new List<Vehicle_Order__c>();

        Map<Id, Vehicle__c> vehiclesToUpdateMap =
            new Map<Id, Vehicle__c>();

        // STEP 4: Check Stock Availability
        for (Vehicle_Order__c order : orderList) {

            if (vehicleStockMap.containsKey(order.Vehicle__c)) {

                Vehicle__c vehicle =
                    vehicleStockMap.get(order.Vehicle__c);

                if (vehicle.Stock_Quantity__c != null &&
                    vehicle.Stock_Quantity__c > 0) {

                    order.Status__c = 'Confirmed';

                    vehicle.Stock_Quantity__c--;

                    ordersToUpdate.add(order);

                    vehiclesToUpdateMap.put(vehicle.Id, vehicle);
                }
            }
        }

        // STEP 5: Update Orders
        if (!ordersToUpdate.isEmpty()) {
            update ordersToUpdate;
        }

        // STEP 6: Update Vehicle Stock
        if (!vehiclesToUpdateMap.isEmpty()) {

            List<Vehicle__c> vehiclesToUpdate =
                vehiclesToUpdateMap.values();

            update vehiclesToUpdate;
        }
    }

    // STEP 7: Finish Method
    global void finish(Database.BatchableContext bc) {

        System.debug('Vehicle Order Batch Job Completed Successfully.');

    }
}