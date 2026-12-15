@IsTest
private class LuxuryConciergeControllerTest {
  // Test successful inquiry submission
  @IsTest
  static void testSubmitInquirySuccess() {
    Test.startTest();

    String caseNumber = LuxuryConciergeController.submitInquiry(
      'John',
      'Smith',
      'john@example.com',
      '7035551234',
      'Vehicle Inquiry',
      'I am interested in a Mercedes-Benz GLC 300.'
    );

    Test.stopTest();

    System.assertNotEquals(null, caseNumber);

    Case inquiry = [
      SELECT
        CaseNumber,
        SuppliedName,
        SuppliedEmail,
        SuppliedPhone,
        Subject,
        Description,
        Origin,
        Status,
        Priority
      FROM Case
      WHERE CaseNumber = :caseNumber
      LIMIT 1
    ];

    System.assertEquals('John Smith', inquiry.SuppliedName);
    System.assertEquals('john@example.com', inquiry.SuppliedEmail);
    System.assertEquals('7035551234', inquiry.SuppliedPhone);
    System.assertEquals('Luxury Motors - Vehicle Inquiry', inquiry.Subject);
    System.assertEquals('Web', inquiry.Origin);
    System.assertEquals('New', inquiry.Status);
    System.assertEquals('Medium', inquiry.Priority);
  }

  // Test missing required fields
  @IsTest
  static void testMissingRequiredFields() {
    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      LuxuryConciergeController.submitInquiry(
        '',
        'Smith',
        'john@example.com',
        '7035551234',
        'Vehicle Inquiry',
        'Interested in a vehicle.'
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
  }

  // Test invalid inquiry type
  @IsTest
  static void testInvalidInquiryType() {
    Boolean exceptionThrown = false;

    Test.startTest();

    try {
      LuxuryConciergeController.submitInquiry(
        'John',
        'Smith',
        'john@example.com',
        '7035551234',
        'Invalid Inquiry',
        'Interested in a vehicle.'
      );
    } catch (AuraHandledException e) {
      exceptionThrown = true;
    }

    Test.stopTest();

    System.assertEquals(true, exceptionThrown);
  }

  // Test all supported inquiry types
  @IsTest
  static void testAllInquiryTypes() {
    List<String> inquiryTypes = new List<String>{
      'Vehicle Inquiry',
      'Private Test Drive',
      'Appointment Assistance',
      'Vehicle Acquisition',
      'General Inquiry'
    };

    Test.startTest();

    for (String inquiryType : inquiryTypes) {
      String caseNumber = LuxuryConciergeController.submitInquiry(
        'Jane',
        'Smith',
        'jane@example.com',
        '7035555678',
        inquiryType,
        'I would like more information.'
      );

      System.assertNotEquals(null, caseNumber);
    }

    Test.stopTest();

    Integer caseCount = [
      SELECT COUNT()
      FROM Case
      WHERE SuppliedEmail = 'jane@example.com'
    ];

    System.assertEquals(5, caseCount);
  }
}
