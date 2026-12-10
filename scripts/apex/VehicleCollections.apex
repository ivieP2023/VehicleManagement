// Retrieve Vehicle records using SOQL
List<Vehicle__c> vehicles = [
    SELECT Id, Vehicle_Name__c, Brand__c,
           Purchase_Price__c, Status__c
    FROM Vehicle__c
];

// Create a Set for unique brands
Set<String> uniqueBrands = new Set<String>();

// Create a Map for Vehicle records
Map<Id, Vehicle__c> vehicleMap =
    new Map<Id, Vehicle__c>();

for (Vehicle__c v : vehicles) {

    uniqueBrands.add(v.Brand__c);

    vehicleMap.put(v.Id, v);
}

System.debug('Total vehicles: ' + vehicles.size());
System.debug('Unique brands: ' + uniqueBrands);
System.debug('Total unique brands: ' + uniqueBrands.size());
System.debug('Total Map records: ' + vehicleMap.size());

// Count vehicles by brand
Map<String, Integer> brandCount =
    new Map<String, Integer>();

for (Vehicle__c v : vehicles) {

    String brand = v.Brand__c;

    if (brandCount.containsKey(brand)) {

        brandCount.put(
            brand, brandCount.get(brand) + 1
        );

    } else {

        brandCount.put(brand, 1);
    }
}

System.debug('Vehicles by brand: ' + brandCount);