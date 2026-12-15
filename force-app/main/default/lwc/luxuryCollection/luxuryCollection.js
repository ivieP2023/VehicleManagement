import LuxuryCollectionBackground from "@salesforce/resourceUrl/LuxuryCollectionBackground";
import { LightningElement, wire } from "lwc";
import getVehicles from "@salesforce/apex/LuxuryCollectionController.getVehicles";
import VehicleBrandLogos from "@salesforce/resourceUrl/VehicleBrandLogos";
import LuxuryVehicleImages from "@salesforce/resourceUrl/LuxuryVehicleImages";
import { NavigationMixin } from "lightning/navigation";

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

export default class LuxuryCollection extends NavigationMixin(
  LightningElement
) {
  vehicles = [];
  error;
  isLoading = true;

  // Filter Properties
  selectedBrand = "All Brands";
  selectedStatus = "All Statuses";
  selectedYear = "All Years";
  selectedSort = "Default Order";
  searchTerm = "";

  // Retrieve Vehicles from Apex
  @wire(getVehicles)
  wiredVehicles({ data, error }) {
    if (data) {
      this.vehicles = data.map((vehicle) => ({
        ...vehicle,

        imageClass: vehicle.Vehicle_Image_URL__c
          ? "vehicle-photo"
          : "brand-logo",

        vehicleImage: vehicle.Vehicle_Image_URL__c
          ? `${LuxuryVehicleImages}/${vehicle.Vehicle_Image_URL__c}`
          : BRAND_LOGOS[vehicle.Brand__c]
            ? `${VehicleBrandLogos}/Logos/${BRAND_LOGOS[vehicle.Brand__c]}`
            : null,

        brandLogo: BRAND_LOGOS[vehicle.Brand__c]
          ? `${VehicleBrandLogos}/Logos/${BRAND_LOGOS[vehicle.Brand__c]}`
          : null,

        isAvailable: vehicle.Status__c === "Available",

        statusClass:
          vehicle.Status__c === "Available"
            ? "status available"
            : "status reserved"
      }));

      this.error = undefined;
      this.isLoading = false;
    } else if (error) {
      this.error = error;
      this.vehicles = [];
      this.isLoading = false;
    }
  }

  // Manufacturer Options
  get brandOptions() {
    const brands = [
      ...new Set(this.vehicles.map((vehicle) => vehicle.Brand__c))
    ]
      .filter(Boolean)
      .sort();

    return ["All Brands", ...brands].map((brand) => ({
      label: brand,
      value: brand,
      selected: brand === this.selectedBrand
    }));
  }

  // Availability Options
  get statusOptions() {
    return ["All Statuses", "Available", "Reserved"].map((status) => ({
      label: status,
      value: status,
      selected: status === this.selectedStatus
    }));
  }
  get heroStyle() {
    return `background-image: linear-gradient(
        rgba(0, 0, 0, 0.25),
        rgba(0, 0, 0, 0.45)
    ), url("${LuxuryCollectionBackground}");`;
  }
  // Dynamic Model Year Options
  get yearOptions() {
    const years = [
      ...new Set(
        this.vehicles
          .map((vehicle) => vehicle.Year__c)
          .filter(Boolean)
          .map(String)
      )
    ].sort((a, b) => Number(b) - Number(a));

    return ["All Years", ...years].map((year) => ({
      label: year,
      value: year,
      selected: year === this.selectedYear
    }));
  }

  // Sorting Options
  get sortOptions() {
    return [
      "Default Order",
      "Newest First",
      "Oldest First",
      "Lowest Mileage",
      "Highest Mileage"
    ].map((sort) => ({
      label: sort,
      value: sort,
      selected: sort === this.selectedSort
    }));
  }

  // Filter Event Handlers
  handleBrandChange(event) {
    this.selectedBrand = event.target.value;
  }

  handleStatusChange(event) {
    this.selectedStatus = event.target.value;
  }

  handleYearChange(event) {
    this.selectedYear = event.target.value;
  }

  handleSortChange(event) {
    this.selectedSort = event.target.value;
  }

  handleSearchChange(event) {
    this.searchTerm = event.target.value;
  }

  // Reset All Filters
  handleResetFilters() {
    this.selectedBrand = "All Brands";
    this.selectedStatus = "All Statuses";
    this.selectedYear = "All Years";
    this.selectedSort = "Default Order";
    this.searchTerm = "";
  }

  // Filter and Sort Vehicles
  get filteredVehicles() {
    const search = this.searchTerm.toLowerCase().trim();

    const results = this.vehicles.filter((vehicle) => {
      const matchesBrand =
        this.selectedBrand === "All Brands" ||
        vehicle.Brand__c === this.selectedBrand;

      const matchesStatus =
        this.selectedStatus === "All Statuses" ||
        vehicle.Status__c === this.selectedStatus;

      const matchesYear =
        this.selectedYear === "All Years" ||
        String(vehicle.Year__c) === this.selectedYear;

      const searchableText = [
        vehicle.Brand__c,
        vehicle.Model__c,
        vehicle.Vehicle_Name__c
      ]
        .filter(Boolean)
        .join(" ")
        .toLowerCase();

      const matchesSearch = searchableText.includes(search);

      return matchesBrand && matchesStatus && matchesYear && matchesSearch;
    });

    // Apply Sorting
    switch (this.selectedSort) {
      case "Newest First":
        return results.sort((a, b) => Number(b.Year__c) - Number(a.Year__c));

      case "Oldest First":
        return results.sort((a, b) => Number(a.Year__c) - Number(b.Year__c));

      case "Lowest Mileage":
        return results.sort(
          (a, b) => (a.Mileage__c ?? Infinity) - (b.Mileage__c ?? Infinity)
        );

      case "Highest Mileage":
        return results.sort(
          (a, b) => (b.Mileage__c ?? -1) - (a.Mileage__c ?? -1)
        );

      default:
        return results;
    }
  }

  // Dynamic Vehicle Count
  get totalVehicles() {
    return this.filteredVehicles.length;
  }

  // Check Original Collection
  get hasVehicles() {
    return this.vehicles.length > 0;
  }

  // Check Filtered Collection
  get hasFilteredVehicles() {
    return this.filteredVehicles.length > 0;
  }
  // Navigate to the selected vehicle details page
  handleVehicleClick(event) {
    const recordId = event.currentTarget.dataset.id;

    this[NavigationMixin.Navigate]({
      type: "comm__namedPage",
      attributes: {
        name: "Vehicle_Details__c"
      },
      state: {
        c__recordId: recordId
      }
    });
  }
}
