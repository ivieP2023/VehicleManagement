import VehicleBrandLogos from "@salesforce/resourceUrl/VehicleBrandLogos";
import { loadScript } from "lightning/platformResourceLoader";
import ChartJS from "@salesforce/resourceUrl/ChartJS";
import { NavigationMixin } from "lightning/navigation";
import { LightningElement, wire } from "lwc";
import getVehicles from "@salesforce/apex/VehicleDashboardController.getVehicles";

export default class VehicleDashboard extends NavigationMixin(
  LightningElement
) {
  chart;
  brandChart;
  chartInitialized = false;

  @wire(getVehicles)
  vehicles;

  // ========================================
  // FILTER PROPERTIES
  // ========================================

  selectedBrand = "ALL";
  selectedStatus = "ALL";
  selectedYear = "ALL";
  searchTerm = "";

  // ========================================
  // DASHBOARD APPEARANCE SETTINGS
  // ========================================

  showAppearance = false;
  labelColor = "#84cc16";

  get dashboardStyle() {
    return `--filter-label-color: ${this.labelColor};`;
  }

  get colorOptions() {
    return [
      { label: "White", value: "#ffffff" },
      { label: "Champagne Gold", value: "#e5c580" },
      { label: "Lime Green", value: "#84cc16" },
      { label: "Emerald Green", value: "#34d399" },
      { label: "Ice Blue", value: "#60a5fa" },
      { label: "Luxury Purple", value: "#c084fc" },
      { label: "Coral Red", value: "#f87171" },
      { label: "Orange", value: "#fb923c" }
    ];
  }

  // Open or Close Appearance Settings
  handleToggleAppearance() {
    this.showAppearance = !this.showAppearance;
  }

  // Change Label Color
  handleColorChange(event) {
    this.labelColor = event.detail.value;

    localStorage.setItem("vehicleDashboardLabelColor", this.labelColor);
  }

  // Reset Default Color
  handleResetAppearance() {
    this.labelColor = "#84cc16";

    localStorage.removeItem("vehicleDashboardLabelColor");
  }

  // Load Saved Customer Preference
  connectedCallback() {
    const savedColor = localStorage.getItem("vehicleDashboardLabelColor");

    if (savedColor) {
      this.labelColor = savedColor;
    }
  }

  // ========================================
  // FILTER OPTIONS
  // ========================================

  get brandOptions() {
    const brands = [
      ...new Set(
        (this.vehicles.data || [])
          .map((vehicle) => vehicle.Brand__c)
          .filter(Boolean)
      )
    ].sort();

    return [
      { label: "All Brands", value: "ALL" },

      ...brands.map((brand) => ({
        label: brand,
        value: brand
      }))
    ];
  }

  get statusOptions() {
    return [
      { label: "All Statuses", value: "ALL" },
      { label: "Available", value: "Available" },
      { label: "Reserved", value: "Reserved" },
      {
        label: "Under Maintenance",
        value: "Under Maintenance"
      },
      { label: "Sold", value: "Sold" }
    ];
  }

  get yearOptions() {
    const years = [
      ...new Set(
        (this.vehicles.data || [])
          .map((vehicle) => vehicle.Year__c)
          .filter(Boolean)
          .map(String)
      )
    ].sort((a, b) => Number(b) - Number(a));

    return [
      { label: "All Years", value: "ALL" },

      ...years.map((year) => ({
        label: year,
        value: year
      }))
    ];
  }

  // ========================================
  // FILTERED VEHICLE RECORDS
  // ========================================

  get filteredVehicles() {
    const search = this.searchTerm.toLowerCase().trim();

    return (this.vehicles.data || []).filter((vehicle) => {
      const matchesBrand =
        this.selectedBrand === "ALL" || vehicle.Brand__c === this.selectedBrand;

      const matchesStatus =
        this.selectedStatus === "ALL" ||
        vehicle.Status__c === this.selectedStatus;

      const matchesYear =
        this.selectedYear === "ALL" ||
        String(vehicle.Year__c) === this.selectedYear;

      const matchesSearch =
        !search ||
        [
          vehicle.Name,
          vehicle.Vehicle_Name__c,
          vehicle.Brand__c,
          vehicle.Model__c
        ].some((value) =>
          String(value || "")
            .toLowerCase()
            .includes(search)
        );

      return matchesBrand && matchesStatus && matchesYear && matchesSearch;
    });
  }

  // ========================================
  // FILTER EVENT HANDLERS
  // ========================================

  handleBrandChange(event) {
    this.selectedBrand = event.detail.value;
  }

  handleStatusChange(event) {
    this.selectedStatus = event.detail.value;
  }

  handleYearChange(event) {
    this.selectedYear = event.detail.value;
  }

  handleSearchChange(event) {
    this.searchTerm = event.target.value || "";
  }

  handleResetFilters() {
    this.selectedBrand = "ALL";
    this.selectedStatus = "ALL";
    this.selectedYear = "ALL";
    this.searchTerm = "";
  }

  get filteredVehicleCount() {
    return this.filteredVehicles.length;
  }

  get noMatchingVehicles() {
    return this.filteredVehicles.length === 0;
  }

  // ========================================
  // DYNAMIC KPI CALCULATIONS
  // ========================================

  get totalVehicles() {
    return this.filteredVehicles.length;
  }

  get availableVehicles() {
    return this.countByStatus("Available");
  }

  get reservedVehicles() {
    return this.countByStatus("Reserved");
  }

  get maintenanceVehicles() {
    return this.countByStatus("Under Maintenance");
  }

  get soldVehicles() {
    return this.countByStatus("Sold");
  }

  countByStatus(status) {
    return this.filteredVehicles.filter(
      (vehicle) => vehicle.Status__c === status
    ).length;
  }

  // ========================================
  // GROUP FILTERED VEHICLES BY BRAND
  // ========================================

  get brandData() {
    const counts = {};

    this.filteredVehicles.forEach((vehicle) => {
      const brand = vehicle.Brand__c || "Unknown";

      counts[brand] = (counts[brand] || 0) + 1;
    });

    return Object.entries(counts).sort((a, b) => b[1] - a[1]);
  }

  // ========================================
  // VEHICLE BRAND LOGOS
  // ========================================

  brandLogos = {};

  getBrandLogo(brand) {
    const logos = {
      Audi: "Audi.png",
      BMW: "BMW.jpeg",
      Ford: "Ford.png",
      Honda: "Honda.jpeg",
      Hyundai: "Hyundai.png",
      Kia: "Kia.png",
      Lexus: "Lexus.jpeg",
      "Mercedes-Benz": "Mercedes.png",
      Porsche: "Porsche.jpeg",
      Tesla: "Tesla.png",
      Toyota: "Toyota.jpeg"
    };

    return logos[brand] ? `${VehicleBrandLogos}/Logos/${logos[brand]}` : null;
  }

  // ========================================
  // LOAD BRAND LOGO IMAGES
  // ========================================

  loadBrandLogos() {
    const brands = [
      "Audi",
      "BMW",
      "Ford",
      "Honda",
      "Hyundai",
      "Kia",
      "Lexus",
      "Mercedes-Benz",
      "Porsche",
      "Tesla",
      "Toyota"
    ];

    brands.forEach((brand) => {
      const logoUrl = this.getBrandLogo(brand);

      if (logoUrl) {
        const image = new Image();

        image.onload = () => {
          this.brandLogos[brand] = image;

          if (this.brandChart) {
            this.brandChart.draw();
          }
        };

        image.onerror = () => {
          console.error(`Unable to load logo for ${brand}:`, logoUrl);
        };

        image.src = logoUrl;
      }
    });
  }

  // ========================================
  // LUXURY BRAND CHART COLORS
  // ========================================

  getBrandColor(brand) {
    const colors = {
      BMW: "#729de8",
      "Mercedes-Benz": "#d4d9e2",
      Porsche: "#d4af65",
      Lexus: "#45c4a0",
      Toyota: "#ce6679",
      Honda: "#dba66c",
      Audi: "#a5a6bd",
      Ford: "#537bd5",
      Hyundai: "#65c5d8",
      Kia: "#ad91d9",
      Tesla: "#bd435b",
      Other: "#94a3b8"
    };

    return colors[brand] || "#94a3b8";
  }

  // ========================================
  // LUXURY VEHICLE STATUS COLORS
  // ========================================

  get statusColors() {
    return [
      "#45c4a0", // Emerald Green
      "#729de8", // Sapphire Blue
      "#d4af65", // Champagne Gold
      "#ad91d9" // Amethyst Purple
    ];
  }

  // ========================================
  // METALLIC GRADIENT COLORS
  // ========================================

  getBrandGradient(context) {
    const chart = context.chart;
    const { ctx, chartArea } = chart;

    const brand = chart.data.labels[context.dataIndex];

    const color = this.getBrandColor(brand);

    if (!chartArea) {
      return color;
    }

    const gradient = ctx.createLinearGradient(
      chartArea.left,
      0,
      chartArea.right,
      0
    );

    gradient.addColorStop(0, `${color}88`);
    gradient.addColorStop(0.45, color);
    gradient.addColorStop(1, color);

    return gradient;
  }

  // ========================================
  // LOAD CHART.JS AND BRAND LOGOS
  // ========================================

  renderedCallback() {
    if (!this.vehicles.data) {
      return;
    }

    if (this.chartInitialized) {
      this.updateChart();
      this.updateBrandChart();
      return;
    }

    this.chartInitialized = true;

    loadScript(this, ChartJS)
      .then(() => {
        this.loadBrandLogos();
        this.initializeChart();
        this.initializeBrandChart();
      })
      .catch((error) => {
        console.error("Chart.js loading error:", error);

        this.chartInitialized = false;
      });
  }

  // ========================================
  // VEHICLE STATUS DOUGHNUT CHART
  // ========================================

  initializeChart() {
    const canvas = this.template.querySelector(".status-chart");

    if (!canvas) {
      return;
    }

    const ctx = canvas.getContext("2d");

    this.chart = new window.Chart(ctx, {
      type: "doughnut",

      plugins: [
        {
          id: "vehicleCountLabels",

          afterDatasetsDraw: (chart) => {
            const { ctx } = chart;

            const dataset = chart.data.datasets[0];
            const meta = chart.getDatasetMeta(0);

            ctx.save();

            // Display Numbers Outside Each Segment
            meta.data.forEach((arc, index) => {
              const value = dataset.data[index];

              if (!value || !chart.getDataVisibility(index)) {
                return;
              }

              const angle = (arc.startAngle + arc.endAngle) / 2;

              const radius = arc.outerRadius;

              const labelX = arc.x + Math.cos(angle) * (radius + 18);

              const labelY = arc.y + Math.sin(angle) * (radius + 18);

              const color = this.statusColors[index];

              ctx.font = "bold 18px Segoe UI";
              ctx.fillStyle = color;
              ctx.textAlign = "center";
              ctx.textBaseline = "middle";

              ctx.fillText(value, labelX, labelY);
            });

            // Display Filtered Total in the Center
            if (meta.data.length > 0) {
              const centerX = meta.data[0].x;
              const centerY = meta.data[0].y;

              ctx.font = "bold 36px Segoe UI";
              ctx.fillStyle = "#ffffff";
              ctx.textAlign = "center";
              ctx.textBaseline = "middle";

              ctx.fillText(this.totalVehicles, centerX, centerY - 10);

              ctx.font = "11px Segoe UI";
              ctx.fillStyle = "#a5a6bd";

              ctx.fillText("TOTAL VEHICLES", centerX, centerY + 18);
            }

            ctx.restore();
          }
        }
      ],

      data: {
        labels: ["Available", "Reserved", "Under Maintenance", "Sold"],

        datasets: [
          {
            data: [
              this.availableVehicles,
              this.reservedVehicles,
              this.maintenanceVehicles,
              this.soldVehicles
            ],

            backgroundColor: this.statusColors,

            borderColor: "#171a20",
            borderWidth: 3,
            hoverOffset: 10
          }
        ]
      },

      options: {
        responsive: true,
        maintainAspectRatio: false,
        cutout: "72%",

        layout: {
          padding: 40
        },

        plugins: {
          legend: {
            position: "right",

            labels: {
              color: "#e2e8f0",
              padding: 20,
              usePointStyle: true,

              font: {
                size: 12
              }
            }
          },

          tooltip: {
            enabled: true
          }
        }
      }
    });
  }

  // ========================================
  // VEHICLES BY BRAND HORIZONTAL BAR CHART
  // ========================================

  initializeBrandChart() {
    const canvas = this.template.querySelector(".brand-chart");

    if (!canvas) {
      return;
    }

    const ctx = canvas.getContext("2d");
    const brands = this.brandData;

    this.brandChart = new window.Chart(ctx, {
      type: "bar",

      plugins: [
        // ========================================
        // DISPLAY BRAND LOGOS
        // ========================================

        {
          id: "brandLogoPlugin",

          afterDraw: (chart) => {
            const { ctx, scales } = chart;
            const yAxis = scales.y;

            ctx.save();

            chart.data.labels.forEach((brand, index) => {
              const logo = this.brandLogos[brand];

              if (!logo || !logo.naturalWidth || !logo.naturalHeight) {
                return;
              }

              // Adjust Logo Size to Row Space
              const rowHeight =
                yAxis.height / Math.max(chart.data.labels.length, 1);

              const logoSize = Math.min(30, rowHeight - 4);

              if (logoSize <= 0) {
                return;
              }

              // Maintain Original Image Proportions
              const ratio = Math.min(
                logoSize / logo.naturalWidth,
                logoSize / logo.naturalHeight
              );

              const width = logo.naturalWidth * ratio;

              const height = logo.naturalHeight * ratio;

              // Position Logo on Left of Brand Name
              const x = 10 + (30 - width) / 2;

              const y = yAxis.getPixelForValue(index) - height / 2;

              ctx.drawImage(logo, x, y, width, height);
            });

            ctx.restore();
          }
        },

        // ========================================
        // DISPLAY VEHICLE COUNTS
        // ========================================

        {
          id: "brandCountLabels",

          afterDatasetsDraw: (chart) => {
            const { ctx } = chart;

            const dataset = chart.data.datasets[0];
            const meta = chart.getDatasetMeta(0);

            ctx.save();

            meta.data.forEach((bar, index) => {
              const value = dataset.data[index];

              const brand = chart.data.labels[index];

              ctx.font = "bold 16px Segoe UI";

              ctx.fillStyle = this.getBrandColor(brand);

              ctx.textAlign = "left";
              ctx.textBaseline = "middle";

              ctx.fillText(value, bar.x + 10, bar.y);
            });

            ctx.restore();
          }
        }
      ],

      // ========================================
      // BRAND CHART DATA
      // ========================================

      data: {
        labels: brands.map((item) => item[0]),

        datasets: [
          {
            label: "Vehicles",

            data: brands.map((item) => item[1]),

            // Apply Metallic Gradient
            backgroundColor: (context) => this.getBrandGradient(context),

            borderColor: (context) =>
              this.getBrandColor(context.chart.data.labels[context.dataIndex]),

            borderWidth: 1,
            borderRadius: 8,
            borderSkipped: false,
            maxBarThickness: 24,

            hoverBackgroundColor: (context) =>
              this.getBrandColor(context.chart.data.labels[context.dataIndex])
          }
        ]
      },

      // ========================================
      // BRAND CHART OPTIONS
      // ========================================

      options: {
        indexAxis: "y",
        responsive: true,
        maintainAspectRatio: false,

        layout: {
          padding: {
            top: 10,
            right: 40,
            bottom: 10,
            left: 50
          }
        },

        plugins: {
          legend: {
            display: false
          },

          tooltip: {
            enabled: true,

            backgroundColor: "#20242e",
            titleColor: "#ffffff",
            bodyColor: "#e2e8f0",
            borderColor: "#475569",
            borderWidth: 1,
            padding: 12,
            cornerRadius: 8
          }
        },

        scales: {
          x: {
            beginAtZero: true,
            grace: "10%",

            ticks: {
              color: "#94a3b8",
              precision: 0,
              stepSize: 1
            },

            grid: {
              color: "#292f39"
            },

            border: {
              display: false
            }
          },

          y: {
            ticks: {
              color: "#e2e8f0",
              autoSkip: false,

              font: {
                size: 12,
                weight: "600"
              }
            },

            grid: {
              display: false
            },

            border: {
              display: false
            }
          }
        }
      }
    });
  }

  // ========================================
  // UPDATE CHARTS WHEN FILTERS CHANGE
  // ========================================

  updateChart() {
    if (this.chart) {
      this.chart.data.datasets[0].data = [
        this.availableVehicles,
        this.reservedVehicles,
        this.maintenanceVehicles,
        this.soldVehicles
      ];

      this.chart.update();
    }
  }

  updateBrandChart() {
    if (this.brandChart) {
      const brands = this.brandData;

      this.brandChart.data.labels = brands.map((item) => item[0]);

      this.brandChart.data.datasets[0].data = brands.map((item) => item[1]);

      // Preserve Metallic Gradients After Filtering
      this.brandChart.data.datasets[0].backgroundColor = (context) =>
        this.getBrandGradient(context);

      this.brandChart.update();
    }
  }

  // ========================================
  // CLEAN UP BOTH CHARTS
  // ========================================

  disconnectedCallback() {
    if (this.chart) {
      this.chart.destroy();
      this.chart = undefined;
    }

    if (this.brandChart) {
      this.brandChart.destroy();
      this.brandChart = undefined;
    }

    this.chartInitialized = false;
  }

  // ========================================
  // VEHICLE RECORD NAVIGATION
  // ========================================

  handleVehicleClick(event) {
    event.preventDefault();

    const recordId = event.currentTarget.dataset.id;

    this[NavigationMixin.Navigate]({
      type: "standard__recordPage",

      attributes: {
        recordId: recordId,
        objectApiName: "Vehicle__c",
        actionName: "view"
      }
    });
  }
}
