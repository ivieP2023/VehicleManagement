List<Vehicle__c> vehicles =
    VehicleService.getVehiclesByStatusAndPrice('Available', 60000);

for (Vehicle__c v : vehicles) {
    System.debug(v.Vehicle_Name__c + ' : $' + v.Purchase_Price__c);
}

System.debug('Total vehicles: ' + vehicles.size());