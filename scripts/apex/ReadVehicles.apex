List<Vehicle__c> vehicles = [
    SELECT Id, Vehicle_Name__c, Brand__c,
           Purchase_Price__c, Status__c
    FROM Vehicle__c
    WHERE Brand__c = 'Porsche'
];

for (Vehicle__c vehicle : vehicles) {
    System.debug(vehicle.Vehicle_Name__c);
    System.debug(vehicle.Purchase_Price__c);
}

System.debug('Total vehicles: ' + vehicles.size());