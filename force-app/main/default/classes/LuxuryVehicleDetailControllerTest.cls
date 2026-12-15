@IsTest
private class LuxuryVehicleDetailControllerTest {
  @TestSetup
  static void setupData() {
    Account account = new Account(Name = 'Luxury Motors Test');
    insert account;

    Vehicle__c vehicle = new Vehicle__c(
      Vehicle_Name__c = 'Mercedes GLC 300',
      Brand__c = 'Mercedes-Benz',
      Model__c = 'GLC 300',
      Year__c = '2026',
      Vehicle_Type__c = 'SUV',
      Color__c = 'Silver',
      VIN__c = 'WDC0G4KB0JV123456',
      License_Plate__c = 'TEST123',
      Mileage__c = 100,
      Purchase_Price__c = 65000,
      Purchase_Date__c = Date.today(),
      Status__c = 'Available',
      Account__c = account.Id
    );

    insert vehicle;
  }

  // Test 1: Retrieve an available vehicle
  @IsTest
  static void testGetVehicleDetails() {
    Vehicle__c vehicle = [
      SELECT Id
      FROM Vehicle__c
      LIMIT 1
    ];

    Test.startTest();

    Vehicle__c result = LuxuryVehicleDetailController.getVehicleDetails(
      vehicle.Id
    );

    Test.stopTest();

    System.assertEquals(vehicle.Id, result.Id);
    System.assertEquals('GLC 300', result.Model__c);
    System.assertEquals('Mercedes-Benz', result.Brand__c);
    System.assertEquals('Available', result.Status__c);
  }

  // Test 2: Missing vehicle ID
  @IsTest
  static void testNullRecordId() {
    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      LuxuryVehicleDetailController.getVehicleDetails(null);
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
  }

  // Test 3: Sold vehicle should not be displayed
  @IsTest
  static void testSoldVehicle() {
    Vehicle__c vehicle = [
      SELECT Id, Status__c
      FROM Vehicle__c
      LIMIT 1
    ];

    vehicle.Status__c = 'Sold';
    update vehicle;

    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      LuxuryVehicleDetailController.getVehicleDetails(vehicle.Id);
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
  }

  // Test 4: Reserved vehicle can be displayed
  @IsTest
  static void testReservedVehicle() {
    Vehicle__c vehicle = [
      SELECT Id, Status__c
      FROM Vehicle__c
      LIMIT 1
    ];

    vehicle.Status__c = 'Reserved';
    update vehicle;

    Test.startTest();

    Vehicle__c result = LuxuryVehicleDetailController.getVehicleDetails(
      vehicle.Id
    );

    Test.stopTest();

    System.assertEquals('Reserved', result.Status__c);
  }
}
