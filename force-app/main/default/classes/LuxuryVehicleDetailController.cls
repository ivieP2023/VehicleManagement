public with sharing class LuxuryVehicleDetailController {
  @AuraEnabled(cacheable=true)
  public static Vehicle__c getVehicleDetails(Id recordId) {
    if (recordId == null) {
      throw new AuraHandledException('Vehicle ID is required.');
    }

    List<Vehicle__c> vehicles = [
      SELECT
        Id,
        Name,
        Vehicle_Name__c,
        Brand__c,
        Model__c,
        Year__c,
        Color__c,
        Vehicle_Type__c,
        Mileage__c,
        Status__c,
        Vehicle_Image_URL__c
      FROM Vehicle__c
      WHERE Id = :recordId AND Status__c IN ('Available', 'Reserved')
      WITH USER_MODE
      LIMIT 1
    ];

    if (vehicles.isEmpty()) {
      throw new AuraHandledException('Vehicle is not available.');
    }

    return vehicles[0];
  }
}
