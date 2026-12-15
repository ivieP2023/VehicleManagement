public with sharing class TestDriveRequestController {
  @AuraEnabled
  public static Id submitTestDriveRequest(
    Id vehicleId,
    String firstName,
    String lastName,
    String email,
    String phone,
    Date preferredDate,
    String preferredTime,
    String comments
  ) {
    // 1. Validate required information
    if (
      vehicleId == null ||
      String.isBlank(firstName) ||
      String.isBlank(lastName) ||
      String.isBlank(email) ||
      String.isBlank(phone) ||
      preferredDate == null ||
      String.isBlank(preferredTime)
    ) {
      throw new AuraHandledException('Please complete all required fields.');
    }

    // 2. Validate appointment date
    if (preferredDate < Date.today()) {
      throw new AuraHandledException('Preferred date cannot be in the past.');
    }

    // 3. Validate and convert appointment time
    Time appointmentTime;

    try {
      List<String> timeParts = preferredTime.split(':');

      if (
        timeParts.size() != 2 ||
        !Pattern.matches('([01][0-9]|2[0-3]):[0-5][0-9]', preferredTime)
      ) {
        throw new AuraHandledException('Invalid time.');
      }

      appointmentTime = Time.newInstance(
        Integer.valueOf(timeParts[0]),
        Integer.valueOf(timeParts[1]),
        0,
        0
      );
    } catch (Exception e) {
      throw new AuraHandledException('Please select a valid appointment time.');
    }

    // 4. Check vehicle availability
    List<Vehicle__c> vehicles = [
      SELECT Id, Status__c
      FROM Vehicle__c
      WHERE Id = :vehicleId AND Status__c = 'Available'
      WITH USER_MODE
      LIMIT 1
    ];

    if (vehicles.isEmpty()) {
      throw new AuraHandledException(
        'This vehicle is not available for a test drive.'
      );
    }

    // 5. Create the test drive request
    Test_Drive_Request__c request = new Test_Drive_Request__c(
      Vehicle__c = vehicleId,
      First_Name__c = firstName.trim(),
      Last_Name__c = lastName.trim(),
      Email__c = email.trim(),
      Phone__c = phone.trim(),
      Preferred_Date__c = preferredDate,
      Preferred_Time__c = appointmentTime,
      Customer_Comments__c = comments,
      Request_Status__c = 'Pending'
    );

    // 6. Save the request
    try {
      insert as user request;

      return request.Id;
    } catch (DmlException e) {
      throw new AuraHandledException(
        'Unable to submit your test drive request. ' +
        'Please verify your information and try again.'
      );
    }
  }
}
