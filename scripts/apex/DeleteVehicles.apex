List<Vehicle__c> vehicles = [
    SELECT Id, Vehicle_Name__c
    FROM Vehicle__c
    WHERE VIN__c = 'TESTVIN1234567891'
];

delete vehicles;

System.debug('Deleted vehicles: ' + vehicles.size());