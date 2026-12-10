List<List<SObject>> searchResults = [
    FIND 'BMW' IN ALL FIELDS
    RETURNING Vehicle__c(
        Id,
        Vehicle_Name__c,
        Brand__c,
        Model__c
    )
];

List<Vehicle__c> vehicles =
    (List<Vehicle__c>) searchResults[0];

System.debug('Vehicles found: ' + vehicles.size());

for (Vehicle__c v : vehicles) {
    System.debug(v.Vehicle_Name__c);
}