public with sharing class LuxuryCollectionController {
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
        Color__c,
        Vehicle_Type__c,
        Mileage__c,
        Status__c,
        Vehicle_Image_URL__c
      FROM Vehicle__c
      WHERE Status__c IN ('Available', 'Reserved')
      WITH USER_MODE
      ORDER BY Brand__c ASC, Model__c ASC
      LIMIT 200
    ];
  }
}
