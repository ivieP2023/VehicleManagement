public with sharing class VehicleService {

    public static List<Vehicle__c> getAvailableVehicles() {
        return getVehiclesByStatus('Available');
    }

    public static List<Vehicle__c> getVehiclesByStatus(String status) {

        return [
            SELECT Id, Vehicle_Name__c, Brand__c,
                   Purchase_Price__c, Status__c
            FROM Vehicle__c
            WHERE Status__c = :status
        ];
    }
    public static List<Vehicle__c> getVehiclesByStatusAndPrice(
    String status, Decimal minPrice) {

    return [
        SELECT Id, Vehicle_Name__c, Brand__c,
               Purchase_Price__c, Status__c
        FROM Vehicle__c
        WHERE Status__c = :status
        AND Purchase_Price__c >= :minPrice
    ];
}
}
