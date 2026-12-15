List<Vehicle__c> vehicles = [
  SELECT Id, Name, Vehicle_Image_URL__c
  FROM Vehicle__c
  WHERE Status__c IN ('Available', 'Reserved') AND Vehicle_Image_URL__c = NULL
];

for (Vehicle__c vehicle : vehicles) {
  vehicle.Vehicle_Image_URL__c = 'LuxuryVehicleImages/' + vehicle.Name + '.jpg';
}

update vehicles;

System.debug('Vehicles updated: ' + vehicles.size());
