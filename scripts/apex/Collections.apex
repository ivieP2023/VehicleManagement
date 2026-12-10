List<String> brands = new List<String>();

brands.add('BMW');
brands.add('Mercedes-Benz');
brands.add('Lexus');
brands.add('BMW');

System.debug('All brands: ' + brands);
System.debug('Total brands: ' + brands.size());
System.debug('First brand: ' + brands[0]);
System.debug('Second brand: ' + brands[1]);
// Set Collection
Set<String> uniqueBrands = new Set<String>(brands);

System.debug('Unique brands: ' + uniqueBrands);
System.debug('Total unique brands: ' + uniqueBrands.size());
System.debug('Contains BMW: ' + uniqueBrands.contains('BMW'));
// Map Collection
Map<String, Decimal> vehiclePrices =
    new Map<String, Decimal>();

vehiclePrices.put('BMW', 75000);
vehiclePrices.put('Mercedes-Benz', 85000);
vehiclePrices.put('Lexus', 65000);

System.debug('Vehicle prices: ' + vehiclePrices);
System.debug('BMW price: ' + vehiclePrices.get('BMW'));
System.debug('Total entries: ' + vehiclePrices.size());
System.debug('Contains Lexus: ' + vehiclePrices.containsKey('Lexus'));