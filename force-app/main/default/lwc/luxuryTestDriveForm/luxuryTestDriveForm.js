import { LightningElement, api } from "lwc";

import submitTestDriveRequest from "@salesforce/apex/TestDriveRequestController.submitTestDriveRequest";

export default class LuxuryTestDriveForm extends LightningElement {
  // Vehicle information received from parent component
  @api recordId;
  @api vehicleName;
  @api vehicleImage;

  // Customer information
  firstName = "";
  lastName = "";
  email = "";
  phone = "";

  // Appointment preferences
  preferredDate = "";
  preferredTime = "";
  comments = "";

  // Form state
  isSubmitting = false;
  isSuccess = false;
  errorMessage = "";
  requestId;

  // Minimum selectable date
  get minDate() {
    const today = new Date();

    const year = today.getFullYear();
    const month = String(today.getMonth() + 1).padStart(2, "0");
    const day = String(today.getDate()).padStart(2, "0");

    return `${year}-${month}-${day}`;
  }

  // Handle customer input
  handleInputChange(event) {
    const field = event.target.name;

    this[field] = event.target.value;
    this.errorMessage = "";
  }

  // Submit test drive request
  async handleSubmit(event) {
    event.preventDefault();

    if (this.isSubmitting) {
      return;
    }

    this.errorMessage = "";

    if (!this.recordId) {
      this.errorMessage = "No vehicle has been selected.";
      return;
    }

    this.isSubmitting = true;

    try {
      this.requestId = await submitTestDriveRequest({
        vehicleId: this.recordId,
        firstName: this.firstName,
        lastName: this.lastName,
        email: this.email,
        phone: this.phone,
        preferredDate: this.preferredDate,
        preferredTime: this.preferredTime,
        comments: this.comments
      });

      this.isSuccess = true;
    } catch (error) {
      this.errorMessage =
        error.body?.message ||
        error.message ||
        "Unable to submit your request. Please try again.";
    } finally {
      this.isSubmitting = false;
    }
  }

  // Dynamic submit button label
  get submitButtonLabel() {
    return this.isSubmitting
      ? "Submitting Request..."
      : "Submit Test Drive Request";
  }

  // Dynamic modal accessibility title
  get modalTitleId() {
    return this.isSuccess ? "success-title" : "modal-title";
  }

  // Notify parent component to close the form
  handleClose() {
    this.dispatchEvent(new CustomEvent("close"));
  }
}
