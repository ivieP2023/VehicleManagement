Account fleetAccount = [
    SELECT Id, Name
    FROM Account
    WHERE Name = 'ABC Fleet Management'
    LIMIT 1
];

List<Vehicle__c> vehicles = new List<Vehicle__c>();

vehicles.add(new Vehicle__c(
    Vehicle_Name__c = 'Porsche Cayenne',
    Vehicle_Type__c = 'SUV',
    Brand__c = 'Porsche',
    Model__c = 'Cayenne',
    Year__c = '2026',
    VIN__c = 'TESTVIN1234567890',
    Color__c = 'White',
    Purchase_Price__c = 95000,
    Purchase_Date__c = Date.today(),
    License_Plate__c = 'TEST001',
    Mileage__c = 100,
    Status__c = 'Available',
    Account__c = fleetAccount.Id
));

vehicles.add(new Vehicle__c(
    Vehicle_Name__c = 'Porsche Macan',
    Vehicle_Type__c = 'SUV',
    Brand__c = 'Porsche',
    Model__c = 'Macan',
    Year__c = '2026',
VIN__c = 'TESTVIN1234567891',
    Color__c = 'Black',
    Purchase_Price__c = 75000,
    Purchase_Date__c = Date.today(),
    License_Plate__c = 'TEST002',
    Mileage__c = 200,
    Status__c = 'Available',
    Account__c = fleetAccount.Id
));

insert vehicles;

System.debug('Total vehicles inserted: ' + vehicles.size());