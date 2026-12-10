@isTest
private class VehicleRestAPITest {

    @isTest
    static void testGetVehicles() {

        // Create a test Account
        Account acc = new Account(
            Name = 'REST API Test Account'
        );
        insert acc;

        // Create a test vehicle
        Vehicle__c vehicle = new Vehicle__c(
            Vehicle_Name__c = 'Test BMW X7',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'BMW',
            Model__c = 'X7',
            VIN__c = '5UXCR6C01T9005679',
            Purchase_Price__c = 95000,
            Purchase_Date__c = Date.today(),
            Status__c = 'Available',
            Account__c = acc.Id,
            Color__c = 'Black',
            License_Plate__c = 'TEST2026',
            Mileage__c = 100,
            Year__c = '2026'
        );
        insert vehicle;

        // Simulate an HTTP GET request
        RestRequest req = new RestRequest();

        req.requestURI = '/services/apexrest/vehicles/';
        req.httpMethod = 'GET';

        req.addParameter('brand', 'BMW');
        req.addParameter('status', 'Available');

        RestContext.request = req;
        RestContext.response = new RestResponse();

        // Execute the REST API
        Test.startTest();

        List<Vehicle__c> results =
            VehicleRestAPI.getVehicles();

        Test.stopTest();

        // Verify the results
        System.assertEquals(1, results.size());
        System.assertEquals('BMW', results[0].Brand__c);
        System.assertEquals('Available', results[0].Status__c);
    }
        @isTest
    static void testCreateVehicle() {

        Account acc = new Account(
            Name = 'POST Test Account'
        );
        insert acc;

        Vehicle__c vehicle = new Vehicle__c(
            Vehicle_Name__c = 'POST Test BMW',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'BMW',
            Model__c = 'X7',
            VIN__c = '5UXCR6C01T9005680',
            Purchase_Price__c = 95000,
            Purchase_Date__c = Date.today(),
            Status__c = 'Available',
            Account__c = acc.Id,
            Color__c = 'Black',
            License_Plate__c = 'POST2026',
            Mileage__c = 100,
            Year__c = '2026'
        );

        // Simulate HTTP POST request
        RestRequest req = new RestRequest();

        req.requestURI = '/services/apexrest/vehicles/';
        req.httpMethod = 'POST';

        req.requestBody = Blob.valueOf(
            JSON.serialize(vehicle)
        );

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        Id vehicleId = VehicleRestAPI.createVehicle();

        Test.stopTest();

        // Verify the response
        System.assertNotEquals(null, vehicleId);
        System.assertEquals(
            201, RestContext.response.statusCode
        );

        // Verify the database record
        Vehicle__c result = [
            SELECT Vehicle_Name__c, Brand__c,
                   Purchase_Price__c
            FROM Vehicle__c
            WHERE Id = :vehicleId
        ];

        System.assertEquals(
            'POST Test BMW', result.Vehicle_Name__c
        );
        System.assertEquals('BMW', result.Brand__c);
        System.assertEquals(95000, result.Purchase_Price__c);
    }
        @isTest
    static void testUpdateVehicle() {

        // Create a test Account
        Account acc = new Account(
            Name = 'PATCH Test Account'
        );
        insert acc;

        // Create a test vehicle
        Vehicle__c vehicle = new Vehicle__c(
            Vehicle_Name__c = 'PATCH Test BMW',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'BMW',
            Model__c = 'X7',
            VIN__c = '5UXCR6C01T9005681',
            Purchase_Price__c = 95000,
            Purchase_Date__c = Date.today(),
            Status__c = 'Available',
            Account__c = acc.Id,
            Color__c = 'Black',
            License_Plate__c = 'PATCH2026',
            Mileage__c = 100,
            Year__c = '2026'
        );
        insert vehicle;

        // Simulate HTTP PATCH request
        RestRequest req = new RestRequest();

        req.requestURI =
            '/services/apexrest/vehicles/' + vehicle.Id;

        req.httpMethod = 'PATCH';

        req.requestBody = Blob.valueOf(
            '{"Purchase_Price__c":98000,' +
            '"Status__c":"Reserved"}'
        );

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        Id updatedId = VehicleRestAPI.updateVehicle();

        Test.stopTest();

        // Verify the returned ID
        System.assertEquals(vehicle.Id, updatedId);

        // Verify updated database record
        Vehicle__c result = [
            SELECT Purchase_Price__c,
                   Status__c,
                   Brand__c
            FROM Vehicle__c
            WHERE Id = :vehicle.Id
        ];

        System.assertEquals(98000, result.Purchase_Price__c);
        System.assertEquals('Reserved', result.Status__c);
        System.assertEquals('BMW', result.Brand__c);
    }
        @isTest
    static void testDeleteVehicle() {

        // Create a test Account
        Account acc = new Account(
            Name = 'DELETE Test Account'
        );
        insert acc;

        // Create a test vehicle
        Vehicle__c vehicle = new Vehicle__c(
            Vehicle_Name__c = 'DELETE Test BMW',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'BMW',
            Model__c = 'X7',
            VIN__c = '5UXCR6C01T9005682',
            Purchase_Price__c = 95000,
            Purchase_Date__c = Date.today(),
            Status__c = 'Available',
            Account__c = acc.Id,
            Color__c = 'Black',
            License_Plate__c = 'DEL2026',
            Mileage__c = 100,
            Year__c = '2026'
        );
        insert vehicle;

        // Simulate HTTP DELETE request
        RestRequest req = new RestRequest();

        req.requestURI =
            '/services/apexrest/vehicles/' + vehicle.Id;

        req.httpMethod = 'DELETE';

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        VehicleRestAPI.deleteVehicle();

        Test.stopTest();

        // Verify HTTP response
        System.assertEquals(
            204, RestContext.response.statusCode
        );

        // Verify the record was deleted
        Integer recordCount = [
            SELECT COUNT()
            FROM Vehicle__c
            WHERE Id = :vehicle.Id
        ];

        System.assertEquals(0, recordCount);
    }
    private static void createPriceTestData() {

    Account acc = new Account(
        Name = 'Price Filter Test Account'
    );
    insert acc;

    List<Vehicle__c> vehicles = new List<Vehicle__c>();

    List<String> brands = new List<String>{
        'BMW', 'BMW', 'BMW', 'Lexus'
    };

    List<String> statuses = new List<String>{
        'Available', 'Available', 'Reserved', 'Available'
    };

    List<Decimal> prices = new List<Decimal>{
        60000, 70000, 85000, 90000
    };

    for (Integer i = 0; i < prices.size(); i++) {

        vehicles.add(new Vehicle__c(
            Vehicle_Name__c = 'Price Test Vehicle ' + i,
            Vehicle_Type__c = 'SUV',
            Brand__c = brands[i],
            Model__c = 'Test Model',
            VIN__c = '5UXCR6C01T900569' + i,
            Purchase_Price__c = prices[i],
            Purchase_Date__c = Date.today(),
            Status__c = statuses[i],
            Account__c = acc.Id,
            Color__c = 'Black',
            License_Plate__c = 'PRICE' + i,
            Mileage__c = 100,
            Year__c = '2026'
        ));
    }

    insert vehicles;
}
    @isTest
    static void testMinimumPriceFilter() {

        createPriceTestData();

        RestRequest req = new RestRequest();
        req.requestURI = '/services/apexrest/vehicles/';
        req.httpMethod = 'GET';

        req.addParameter('minPrice', '70000');

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        List<Vehicle__c> results =
            VehicleRestAPI.getVehicles();

        Test.stopTest();

        System.assertEquals(3, results.size());

        for (Vehicle__c vehicle : results) {
            System.assert(
                vehicle.Purchase_Price__c >= 70000
            );
        }
    }

    @isTest
    static void testCombinedFilters() {

        createPriceTestData();

        RestRequest req = new RestRequest();
        req.requestURI = '/services/apexrest/vehicles/';
        req.httpMethod = 'GET';

        req.addParameter('brand', 'BMW');
        req.addParameter('status', 'Available');
        req.addParameter('minPrice', '70000');

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        List<Vehicle__c> results =
            VehicleRestAPI.getVehicles();

        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('BMW', results[0].Brand__c);
        System.assertEquals('Available', results[0].Status__c);
        System.assertEquals(70000, results[0].Purchase_Price__c);
    }

    @isTest
    static void testNoMatchingVehicles() {

        createPriceTestData();

        RestRequest req = new RestRequest();
        req.requestURI = '/services/apexrest/vehicles/';
        req.httpMethod = 'GET';

        req.addParameter('minPrice', '10000000');

        RestContext.request = req;
        RestContext.response = new RestResponse();

        Test.startTest();

        List<Vehicle__c> results =
            VehicleRestAPI.getVehicles();

        Test.stopTest();

        System.assertEquals(0, results.size());
    }
}