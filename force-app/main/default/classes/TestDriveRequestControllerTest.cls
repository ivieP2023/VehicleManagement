@IsTest
private class TestDriveRequestControllerTest {
  @TestSetup
  static void setupTestData() {
    Account account = new Account(Name = 'Luxury Motors Test');
    insert account;

    Vehicle__c vehicle = new Vehicle__c(
      Vehicle_Name__c = 'Mercedes-Benz GLC 300',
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

  // Test 1: Successful submission
  @IsTest
  static void testSuccessfulSubmission() {
    Vehicle__c vehicle = [SELECT Id FROM Vehicle__c LIMIT 1];

    Test.startTest();

    Id requestId = TestDriveRequestController.submitTestDriveRequest(
      vehicle.Id,
      'John',
      'Smith',
      'john@example.com',
      '7035551234',
      Date.today().addDays(5),
      '10:30',
      'Interested in this vehicle.'
    );

    Test.stopTest();

    Test_Drive_Request__c request = [
      SELECT
        Id,
        Vehicle__c,
        First_Name__c,
        Last_Name__c,
        Email__c,
        Phone__c,
        Preferred_Date__c,
        Preferred_Time__c,
        Request_Status__c,
        Customer_Comments__c
      FROM Test_Drive_Request__c
      WHERE Id = :requestId
    ];

    System.assertEquals(vehicle.Id, request.Vehicle__c);
    System.assertEquals('John', request.First_Name__c);
    System.assertEquals('Smith', request.Last_Name__c);
    System.assertEquals('john@example.com', request.Email__c);
    System.assertEquals('7035551234', request.Phone__c);
    System.assertEquals('Pending', request.Request_Status__c);
    System.assertEquals(Date.today().addDays(5), request.Preferred_Date__c);
    System.assertEquals(
      Time.newInstance(10, 30, 0, 0),
      request.Preferred_Time__c
    );
    System.assertEquals(
      'Interested in this vehicle.',
      request.Customer_Comments__c
    );
  }

  // Test 2: Missing required information
  @IsTest
  static void testMissingRequiredFields() {
    Vehicle__c vehicle = [SELECT Id FROM Vehicle__c LIMIT 1];

    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      TestDriveRequestController.submitTestDriveRequest(
        vehicle.Id,
        '',
        'Smith',
        'john@example.com',
        '7035551234',
        Date.today().addDays(5),
        '10:30',
        null
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
    System.assertEquals(0, [SELECT COUNT() FROM Test_Drive_Request__c]);
  }

  // Test 3: Past appointment date
  @IsTest
  static void testPastAppointmentDate() {
    Vehicle__c vehicle = [SELECT Id FROM Vehicle__c LIMIT 1];

    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      TestDriveRequestController.submitTestDriveRequest(
        vehicle.Id,
        'John',
        'Smith',
        'john@example.com',
        '7035551234',
        Date.today().addDays(-1),
        '10:30',
        null
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
    System.assertEquals(0, [SELECT COUNT() FROM Test_Drive_Request__c]);
  }

  // Test 4: Invalid appointment time
  @IsTest
  static void testInvalidAppointmentTime() {
    Vehicle__c vehicle = [SELECT Id FROM Vehicle__c LIMIT 1];

    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      TestDriveRequestController.submitTestDriveRequest(
        vehicle.Id,
        'John',
        'Smith',
        'john@example.com',
        '7035551234',
        Date.today().addDays(5),
        '25:90',
        null
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
    System.assertEquals(0, [SELECT COUNT() FROM Test_Drive_Request__c]);
  }

  // Test 5: Reserved vehicle
  @IsTest
  static void testReservedVehicle() {
    Vehicle__c vehicle = [
      SELECT Id, Status__c
      FROM Vehicle__c
      LIMIT 1
    ];

    vehicle.Status__c = 'Reserved';
    update vehicle;

    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      TestDriveRequestController.submitTestDriveRequest(
        vehicle.Id,
        'John',
        'Smith',
        'john@example.com',
        '7035551234',
        Date.today().addDays(5),
        '10:30',
        null
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
    System.assertEquals(0, [SELECT COUNT() FROM Test_Drive_Request__c]);
  }
}
