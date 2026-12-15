import { LightningElement, wire } from "lwc";
import { CurrentPageReference, NavigationMixin } from "lightning/navigation";

import getVehicleDetails from "@salesforce/apex/LuxuryVehicleDetailController.getVehicleDetails";

import VehicleBrandLogos from "@salesforce/resourceUrl/VehicleBrandLogos";
import LuxuryVehicleImages from "@salesforce/resourceUrl/LuxuryVehicleImages";

const BRAND_LOGOS = {
  "Mercedes-Benz": "Mercedes.png",
  BMW: "BMW.jpeg",
  Lexus: "Lexus.jpeg",
  Toyota: "Toyota.jpeg",
  Honda: "Honda.jpeg",
  Porsche: "Porsche.jpeg",
  Audi: "Audi.png",
  Ford: "Ford.png",
  Tesla: "Tesla.png",
  Hyundai: "Hyundai.png",
  Kia: "Kia.png"
};

export default class LuxuryVehicleDetail extends NavigationMixin(
  LightningElement
) {
  recordId;
  vehicle;
  error;
  isLoading = true;

  // Control Test Drive modal visibility
  showTestDriveForm = false;

  // Retrieve the selected vehicle ID from the page URL
  @wire(CurrentPageReference)
  getPageReference(pageReference) {
    if (pageReference) {
      const recordId = pageReference.state?.c__recordId;

      if (recordId !== this.recordId) {
        this.vehicle = undefined;
        this.error = undefined;
        this.isLoading = true;
        this.showTestDriveForm = false;
        this.recordId = recordId;
      }

      if (!recordId) {
        this.error = "No vehicle was selected.";
        this.isLoading = false;
      }
    }
  }

  // Retrieve vehicle details from Apex
  @wire(getVehicleDetails, { recordId: "$recordId" })
  wiredVehicle({ data, error }) {
    if (data) {
      this.vehicle = {
        ...data,

        vehicleImage: data.Vehicle_Image_URL__c
          ? `${LuxuryVehicleImages}/${data.Vehicle_Image_URL__c}`
          : null,

        brandLogo: BRAND_LOGOS[data.Brand__c]
          ? `${VehicleBrandLogos}/Logos/${BRAND_LOGOS[data.Brand__c]}`
          : null,

        statusClass:
          data.Status__c === "Available"
            ? "status available"
            : "status reserved"
      };

      this.error = undefined;
      this.isLoading = false;
    } else if (error) {
      this.error = error;
      this.vehicle = undefined;
      this.isLoading = false;
      this.showTestDriveForm = false;
    }
  }

  // Check whether vehicle data exists
  get hasVehicle() {
    return Boolean(this.vehicle);
  }

  // Generate the vehicle title
  get vehicleTitle() {
    if (!this.vehicle) {
      return "";
    }

    return `${this.vehicle.Year__c} ${this.vehicle.Brand__c} ${this.vehicle.Model__c}`;
  }

  // Check vehicle availability
  get isAvailable() {
    return this.vehicle?.Status__c === "Available";
  }

  // Open the Test Drive Form
  handleOpenTestDrive() {
    if (this.isAvailable) {
      this.showTestDriveForm = true;
    }
  }

  // Close the Test Drive Form
  handleCloseTestDrive() {
    this.showTestDriveForm = false;
  }

  // Return to the Collection page
  handleBackToCollection() {
    this.showTestDriveForm = false;

    this[NavigationMixin.Navigate]({
      type: "comm__namedPage",
      attributes: {
        name: "Collection__c"
      }
    });
  }
}
