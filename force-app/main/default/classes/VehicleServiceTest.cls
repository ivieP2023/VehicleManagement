@isTest
private class VehicleServiceTest {

    @testSetup
    static void setupTestData() {

        Account acc = new Account(
            Name = 'Test Vehicle Account'
        );
        insert acc;

        List<Vehicle__c> vehicles = new List<Vehicle__c>();

        vehicles.add(new Vehicle__c(
            Vehicle_Name__c = 'Test BMW X5',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'BMW',
            Model__c = 'X5',
            VIN__c = 'TESTVIN1234567892',
            Year__c = '2026',
            Color__c = 'Black',
            License_Plate__c = 'TEST123',
            Purchase_Date__c = Date.today(),
            Purchase_Price__c = 75000,
            Mileage__c = 100,
            Account__c = acc.Id,
            Status__c = 'Available'
        ));

        vehicles.add(new Vehicle__c(
            Vehicle_Name__c = 'Test Lexus NX',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'Lexus',
            Model__c = 'NX',
            VIN__c = 'TESTVIN1234567893',
            Year__c = '2026',
            Color__c = 'Black',
            License_Plate__c = 'TEST124',
            Purchase_Date__c = Date.today(),
            Purchase_Price__c = 55000,
            Mileage__c = 100,
            Account__c = acc.Id,
            Status__c = 'Available'
        ));

        vehicles.add(new Vehicle__c(
            Vehicle_Name__c = 'Test Mercedes GLE',
            Vehicle_Type__c = 'SUV',
            Brand__c = 'Mercedes-Benz',
            Model__c = 'GLE',
            VIN__c = 'TESTVIN1234567894',
            Year__c = '2026',
            Color__c = 'Black',
            License_Plate__c = 'TEST125',
            Purchase_Date__c = Date.today(),
            Purchase_Price__c = 85000,
            Mileage__c = 100,
            Account__c = acc.Id,
            Status__c = 'Sold'
        ));

        insert vehicles;
    }

    @isTest
    static void testGetAvailableVehicles() {

        Test.startTest();

        List<Vehicle__c> results =
            VehicleService.getAvailableVehicles();

        Test.stopTest();

        System.assertEquals(2, results.size());

        for (Vehicle__c v : results) {
            System.assertEquals('Available', v.Status__c);
        }
    }

    @isTest
    static void testGetVehiclesByStatus() {

        Test.startTest();

        List<Vehicle__c> results =
            VehicleService.getVehiclesByStatus('Sold');

        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals('Sold', results[0].Status__c);
        System.assertEquals(
            'Test Mercedes GLE',
            results[0].Vehicle_Name__c
        );
    }

    @isTest
    static void testGetVehiclesByStatusAndPrice() {

        Test.startTest();

        List<Vehicle__c> results =
            VehicleService.getVehiclesByStatusAndPrice(
                'Available', 60000
            );

        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals(
            'Test BMW X5',
            results[0].Vehicle_Name__c
        );
        System.assertEquals(
            75000,
            results[0].Purchase_Price__c
        );
    }

    @isTest
    static void testNoMatchingVehicles() {

        Test.startTest();

        List<Vehicle__c> results =
            VehicleService.getVehiclesByStatus('Reserved');

        Test.stopTest();

        System.assertEquals(0, results.size());
    }
}