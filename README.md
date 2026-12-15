
# Luxury Motors | Vehicle Management Platform

A Salesforce-based vehicle management platform that combines internal asset management, data analytics, customer engagement, and a luxury automotive digital experience.

## Live Website

[Explore Luxury Motors](https://orgfarm-4401edf0a9-dev-ed.develop.my.site.com/luxurymotors/s/)

## Project Overview

Luxury Motors is an end-to-end Salesforce application designed to manage vehicle inventory, monitor business operations, and provide customers with a personalized automotive experience.

The platform integrates Salesforce Lightning Experience, Experience Cloud, Apex, Lightning Web Components, Salesforce Flow, and automated deployment validation through GitHub Actions.

## Key Features

### Vehicle Management

- Custom vehicle inventory management
- Vehicle specifications and manufacturer information
- Vehicle availability and status tracking
- Employee and account relationships
- Automated field validation
- Apex triggers and trigger handlers
- REST API integration

### Vehicle Analytics Dashboard

- Interactive Lightning Web Components dashboard
- Dynamic key performance indicators
- Vehicle inventory visualization
- Manufacturer and availability breakdown
- Search, filtering, and sorting
- Chart.js integration

### Luxury Motors Experience Cloud

A customer-facing automotive website featuring:

- Responsive luxury-themed home page
- Dynamic vehicle collection
- Manufacturer logos and vehicle photography
- Advanced inventory filtering and search
- Individual vehicle detail pages
- Private test drive requests
- Customer concierge services

### Test Drive Management

- Customer appointment request form
- Vehicle availability validation
- Preferred appointment date and time
- Automated request number generation
- Request status management
- Customized email acknowledgment

### Customer Concierge

- Public customer inquiry form
- Salesforce Case management integration
- Inquiry categorization
- Automated case reference numbers
- Personalized HTML confirmation emails
- Guest user access controls

## Technology Stack

| Technology | Purpose |
| --- | --- |
| Salesforce Platform | Application infrastructure |
| Experience Cloud | Customer-facing website |
| Lightning Web Components | Front-end development |
| Apex | Server-side business logic |
| SOQL | Salesforce data queries |
| Salesforce Flow | Business process automation |
| Salesforce REST API | Data integration |
| JavaScript | Client-side functionality |
| HTML5 and CSS3 | User interface and responsive design |
| Chart.js | Data visualization |
| Salesforce CLI | Development and deployment |
| Git and GitHub | Source control |
| GitHub Actions | Continuous integration |
| VS Code | Development environment |

## Application Architecture

Customer Experience Cloud Website
    |
    v
Lightning Web Components
    |
    v
Apex Controllers and Services
    |
    v
Salesforce Data Model
    |
    v
Salesforce Flow and Email Automation

## Data Model

### Custom Objects

- Vehicle__c
- Employee__c
- Test_Drive_Request__c

### Standard Objects

- Account
- Contact
- Case

## Security

The application incorporates Salesforce security mechanisms:

- Object-level permissions
- Field-level security
- Record-level sharing
- Apex class access controls
- User-mode database operations
- Guest user permission management
- Server-side input validation

Public users can submit customer inquiries without requiring access to private Case records.

## Project Structure

```text
VehicleManagement/
|
|-- force-app/main/default/
|   |-- classes/
|   |-- triggers/
|   |-- lwc/
|   |-- objects/
|   |-- flows/
|   |-- staticresources/
|   |-- experiences/
|   |-- networks/
|
|-- .github/workflows/
|-- config/
|-- scripts/
|-- sfdx-project.json
|-- README.md
```

## Prerequisites

- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- Salesforce Developer Edition org
- Git
- GitHub account
- Experience Cloud enabled

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/ivieP2023/VehicleManagement.git
cd VehicleManagement
```

Repository access is required.

### 2. Authenticate Salesforce

```bash
sf org login web --alias VehicleDev
```

### 3. Deploy Salesforce Metadata

```bash
sf project deploy start --source-dir force-app --target-org VehicleDev --wait 30
```

Additional org-specific configuration may be required for Experience Cloud, guest permissions, email verification, and sample data.

### 4. Open Salesforce

```bash
sf org open --target-org VehicleDev
```

## Testing

The project includes Apex unit tests for business logic, controllers, and trigger functionality.

Run local Apex tests:

```bash
sf apex run test --test-level RunLocalTests --target-org VehicleDev --result-format human --code-coverage --wait 30
```

## Continuous Integration

GitHub Actions supports automated Salesforce deployment validation.

The development workflow includes:

- Feature branch development
- Pull requests
- Automated deployment validation
- Apex test execution
- Code review and integration
- Version-controlled metadata

Validate a deployment without committing changes to Salesforce:

```bash
sf project deploy start --source-dir force-app --target-org VehicleDev --dry-run --test-level RunLocalTests --wait 30
```

## Development Practices

- Source-driven development
- Modular Apex architecture
- Separation of presentation and business logic
- Reusable Lightning Web Components
- Automated business processes
- Secure database operations
- Version-controlled Salesforce metadata

## Project Status

Active development and continuous enhancement.

This project is a technical demonstration of Salesforce application development, customer experience design, automation, analytics, and software engineering practices.

Vehicle images and inventory information are provided for demonstration purposes.

## Developer

**IvieP**

Software Engineering | Data Engineering | Salesforce Development

[GitHub Profile](https://github.com/ivieP2023)

---

**Luxury Motors**

Exclusivity. Performance. Craftsmanship.

*Excellence Without Compromise.*
