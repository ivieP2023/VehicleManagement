public with sharing class VehicleService {

    public static List<Vehicle__c> getAvailableVehicles() {

        return [
            SELECT Id, Vehicle_Name__c, Brand__c,
                   Purchase_Price__c, Status__c
            FROM Vehicle__c
            WHERE Status__c = 'Available'
        ];
    }
}