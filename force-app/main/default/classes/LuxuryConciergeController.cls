public with sharing class LuxuryConciergeController {
  @AuraEnabled
  public static String submitInquiry(
    String firstName,
    String lastName,
    String email,
    String phone,
    String inquiryType,
    String message
  ) {
    // Validate required fields
    if (
      String.isBlank(firstName) ||
      String.isBlank(lastName) ||
      String.isBlank(email) ||
      String.isBlank(phone) ||
      String.isBlank(inquiryType) ||
      String.isBlank(message)
    ) {
      throw new AuraHandledException('Please complete all required fields.');
    }

    // Validate inquiry type
    Set<String> allowedInquiryTypes = new Set<String>{
      'Vehicle Inquiry',
      'Private Test Drive',
      'Appointment Assistance',
      'Vehicle Acquisition',
      'General Inquiry'
    };

    if (!allowedInquiryTypes.contains(inquiryType)) {
      throw new AuraHandledException('Please select a valid inquiry type.');
    }

    // Create customer inquiry
    Case inquiry = new Case(
      SuppliedName = firstName.trim() + ' ' + lastName.trim(),
      SuppliedEmail = email.trim(),
      SuppliedPhone = phone.trim(),
      Subject = 'Luxury Motors - ' + inquiryType,
      Description = message.trim(),
      Origin = 'Web',
      Status = 'New',
      Priority = 'Medium'
    );

    try {
      insert as user inquiry;

      Case createdCase = [
        SELECT CaseNumber
        FROM Case
        WHERE Id = :inquiry.Id
        LIMIT 1
      ];

      return createdCase.CaseNumber;
    } catch (Exception e) {
      throw new AuraHandledException(
        'Unable to submit your inquiry. Please try again.'
      );
    }
  }
}
