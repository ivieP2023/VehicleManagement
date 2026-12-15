public with sharing class VehicleDashboardController {
  @AuraEnabled(cacheable=true)
  public static List<Vehicle__c> getVehicles() {
    return [
      SELECT
        Id,
        Name,
        Vehicle_Name__c,
        Brand__c,
        Model__c,
        Year__c,
        Status__c,
        Mileage__c,
        Purchase_Price__c
      FROM Vehicle__c
      WITH USER_MODE
      ORDER BY Name ASC
    ];
  }
}
