List<AggregateResult> results = [
    SELECT Brand__c, COUNT(Id) total
    FROM Vehicle__c
    GROUP BY Brand__c
    ORDER BY COUNT(Id) DESC
];

for (AggregateResult result : results) {

    String brand = (String) result.get('Brand__c');
    Integer total = (Integer) result.get('total');

    System.debug(brand + ': ' + total);
}

// Vehicle financial summary by brand
List<AggregateResult> priceResults = [
    SELECT Brand__c,
           COUNT(Id) total,
           SUM(Purchase_Price__c) totalPrice,
           AVG(Purchase_Price__c) avgPrice,
           MIN(Purchase_Price__c) minPrice,
           MAX(Purchase_Price__c) maxPrice
    FROM Vehicle__c
    GROUP BY Brand__c
    HAVING COUNT(Id) >= 2
    ORDER BY SUM(Purchase_Price__c) DESC
];

for (AggregateResult r : priceResults) {

    System.debug(
        'Brand: ' + r.get('Brand__c') +
        ' | Count: ' + r.get('total') +
        ' | Total: ' + r.get('totalPrice') +
        ' | Average: ' + r.get('avgPrice') +
        ' | Min: ' + r.get('minPrice') +
        ' | Max: ' + r.get('maxPrice')
    );
}