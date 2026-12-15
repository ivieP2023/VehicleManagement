import { LightningElement } from "lwc";
import LuxuryMotorsLogo from "@salesforce/resourceUrl/LuxuryMotorsLogo";
import submitInquiry from "@salesforce/apex/LuxuryConciergeController.submitInquiry";

export default class LuxuryConcierge extends LightningElement {
  logoUrl = LuxuryMotorsLogo;

  firstName = "";
  lastName = "";
  email = "";
  phone = "";
  inquiryType = "";
  message = "";

  isSubmitting = false;
  successMessage = "";
  errorMessage = "";

  // Handle customer input
  handleInputChange(event) {
    const field = event.target.name;
    this[field] = event.target.value;

    this.errorMessage = "";
    this.successMessage = "";
  }

  // Dynamic submit button label
  get submitButtonLabel() {
    return this.isSubmitting
      ? "Submitting Inquiry..."
      : "Submit Private Inquiry";
  }

  // Submit customer inquiry
  async handleSubmit(event) {
    event.preventDefault();

    if (this.isSubmitting) {
      return;
    }

    this.isSubmitting = true;
    this.errorMessage = "";
    this.successMessage = "";

    try {
      const caseNumber = await submitInquiry({
        firstName: this.firstName,
        lastName: this.lastName,
        email: this.email,
        phone: this.phone,
        inquiryType: this.inquiryType,
        message: this.message
      });

      this.successMessage =
        `Thank you, ${this.firstName}. ` +
        `Your inquiry has been received. ` +
        `Reference Number: ${caseNumber}. ` +
        `Our concierge team will contact you shortly.`;

      this.resetForm();
    } catch (error) {
      this.errorMessage =
        error.body?.message ||
        "Unable to submit your inquiry. Please try again.";
    } finally {
      this.isSubmitting = false;
    }
  }

  // Reset form after successful submission
  resetForm() {
    this.firstName = "";
    this.lastName = "";
    this.email = "";
    this.phone = "";
    this.inquiryType = "";
    this.message = "";

    const form = this.template.querySelector("form");

    if (form) {
      form.reset();
    }
  }
}
