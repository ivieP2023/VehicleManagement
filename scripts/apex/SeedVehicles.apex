Account acc = [
    SELECT Id
    FROM Account
    LIMIT 1
];

List<Vehicle__c> vehicles = new List<Vehicle__c>();

List<String> brands = new List<String>{
    'BMW', 'BMW',
    'Mercedes-Benz', 'Mercedes-Benz',
    'Lexus', 'Lexus',
    'Porsche', 'Porsche',
    'Toyota', 'Honda'
};

List<String> models = new List<String>{
    'X7', 'X6',
    'GLS 580', 'G 550',
    'RX 500h', 'LX 600',
    'Taycan', 'Panamera',
    'Land Cruiser', 'Pilot'
};

List<Decimal> prices = new List<Decimal>{
    98000, 85000, 115000, 155000,
    72000, 110000, 125000, 135000,
    65000, 55000
};

List<String> statuses = new List<String>{
    'Available', 'Reserved',
    'Available', 'Sold',
    'Available', 'Reserved',
    'Available', 'Sold',
    'Under Maintenance', 'Available'
};

List<String> types = new List<String>{
    'SUV', 'SUV', 'SUV', 'SUV',
    'SUV', 'SUV', 'Sedan', 'Sedan',
    'SUV', 'SUV'
};

for (Integer i = 0; i < brands.size(); i++) {

    Vehicle__c vehicle = new Vehicle__c(
        Vehicle_Name__c = brands[i] + ' ' + models[i],
        Brand__c = brands[i],
        Model__c = models[i],
        Vehicle_Type__c = types[i],
        Purchase_Price__c = prices[i],
        Status__c = statuses[i],
        VIN__c = 'SEED2026VIN0000' + String.valueOf(10 + i),
        Year__c = '2026',
        Color__c = 'Black',
        Purchase_Date__c = Date.today(),
        License_Plate__c = 'NEW2026' + String.valueOf(i),
        Mileage__c = 100,
        Account__c = acc.Id,
        Description__c = 'Vehicle Management sample data'
    );

    vehicles.add(vehicle);
}

insert vehicles;

System.debug('Vehicles created: ' + vehicles.size());