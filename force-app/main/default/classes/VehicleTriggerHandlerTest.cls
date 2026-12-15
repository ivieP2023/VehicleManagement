@isTest
private class VehicleTriggerHandlerTest {
  @testSetup
  static void setupTestData() {
    Account acc = new Account(Name = 'Trigger Test Account');
    insert acc;
  }

  // Reusable test data factory
  private static Vehicle__c createVehicle(
    String vin,
    String plate,
    Id accountId
  ) {
    return new Vehicle__c(
      Vehicle_Name__c = 'Test BMW X5',
      Vehicle_Type__c = 'SUV',
      Brand__c = 'BMW',
      Model__c = 'X5',
      VIN__c = vin,
      Year__c = '2026',
      Color__c = 'Black',
      License_Plate__c = plate,
      Purchase_Date__c = Date.today(),
      Purchase_Price__c = 75000,
      Mileage__c = 100,
      Account__c = accountId,
      Status__c = 'Available'
    );
  }

  @isTest
  static void testBeforeInsert() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567801', 'TRG001', acc.Id);

    Test.startTest();
    insert vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Description__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals('2026 BMW X5', result.Description__c);
  }

  @isTest
  static void testBeforeUpdate() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567802', 'TRG002', acc.Id);

    insert vehicle;

    vehicle.Model__c = 'X7';

    Test.startTest();
    update vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Description__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals('2026 BMW X7', result.Description__c);
  }

  @isTest
  static void testBulkInsert() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    List<Vehicle__c> vehicles = new List<Vehicle__c>();

    for (Integer i = 0; i < 200; i++) {
      String vin = 'TESTVIN' + String.valueOf(i).leftPad(10, '0');

      String plate = 'TRG' + String.valueOf(i).leftPad(3, '0');

      vehicles.add(createVehicle(vin, plate, acc.Id));
    }

    Test.startTest();
    insert vehicles;
    Test.stopTest();

    List<Vehicle__c> results = [
      SELECT Description__c
      FROM Vehicle__c
    ];

    System.assertEquals(200, results.size());

    for (Vehicle__c v : results) {
      System.assertEquals('2026 BMW X5', v.Description__c);
    }
  }
  @isTest
  static void testUpdateYear() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567803', 'TRG003', acc.Id);

    insert vehicle;

    vehicle.Year__c = '2025';

    Test.startTest();
    update vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Description__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals('2025 BMW X5', result.Description__c);
  }

  @isTest
  static void testUpdateBrand() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567804', 'TRG004', acc.Id);

    insert vehicle;

    vehicle.Brand__c = 'Porsche';

    Test.startTest();
    update vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Description__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals('2026 Porsche X5', result.Description__c);
  }

  @isTest
  static void testUpdateMileageOnly() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567805', 'TRG005', acc.Id);

    insert vehicle;

    vehicle.Description__c = 'Custom Description';
    update vehicle;

    vehicle.Mileage__c = 500;

    Test.startTest();
    update vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Description__c, Mileage__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals('Custom Description', result.Description__c);

    System.assertEquals(500, result.Mileage__c);
  }
  @isTest
  static void testMileageUnchanged() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567806', 'TRG006', acc.Id);

    insert vehicle;

    vehicle.Mileage__c = 100;

    Test.startTest();
    update vehicle;
    Test.stopTest();

    Vehicle__c result = [
      SELECT Mileage__c
      FROM Vehicle__c
      WHERE Id = :vehicle.Id
    ];

    System.assertEquals(100, result.Mileage__c);
  }
  @isTest
  static void testMileageDecrease() {
    Account acc = [SELECT Id FROM Account LIMIT 1];

    Vehicle__c vehicle = createVehicle('TESTVIN1234567807', 'TRG007', acc.Id);

    insert vehicle;

    vehicle.Mileage__c = 50;

    Test.startTest();

    Database.SaveResult result = Database.update(vehicle, false);

    Test.stopTest();

    System.assertEquals(false, result.isSuccess());

    System.assertEquals(
      'Mileage cannot be less than the previous mileage.',
      result.getErrors()[0].getMessage()
    );
  }
}
