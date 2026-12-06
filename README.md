# 🚗 WhatNext Vision Motors: Shaping the Future of Mobility with Innovation and Excellence

## 📌 Project Overview

WhatNext Vision Motors is a Salesforce-based vehicle management application developed to simplify and automate vehicle order processing and inventory management.

The project uses Salesforce Apex programming to implement business logic, validate vehicle stock availability, manage vehicle orders, and automate background processing using Batch Apex and Scheduled Apex.

This project demonstrates practical implementation of Salesforce development concepts, including Apex Triggers, Trigger Handler patterns, SOQL queries, Batch Processing, and Scheduled Jobs.

## 🎯 Project Objectives

- Automate vehicle order management.
- Validate vehicle stock availability before processing orders.
- Prevent invalid vehicle orders.
- Maintain accurate inventory records.
- Process large volumes of vehicle order records efficiently.
- Schedule automated batch processing.
- Improve reliability and efficiency of vehicle management operations.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce CRM | Application platform |
| Apex | Business logic implementation |
| Apex Triggers | Automating record operations |
| Trigger Handler | Separating trigger logic |
| SOQL | Retrieving Salesforce records |
| Batch Apex | Processing large data volumes |
| Scheduled Apex | Automating batch execution |
| Salesforce Developer Console | Developing and testing Apex |
| VS Code | Salesforce development |
| Git & GitHub | Version control and project hosting |

## ⚙️ Key Features

### 1. Vehicle Order Management
Manages vehicle order records and handles order-related operations.

### 2. Stock Availability Validation
Checks vehicle stock availability before allowing an order to proceed.

### 3. Apex Trigger Automation
Uses Apex triggers to execute business logic automatically when vehicle order records are inserted or updated.

### 4. Trigger Handler Pattern
Separates business logic from trigger code to improve code organization, readability, and maintainability.

### 5. Batch Apex Processing
Processes vehicle order records in batches to support efficient background processing.

### 6. Scheduled Batch Execution
Uses Scheduled Apex to execute the batch job automatically according to a configured schedule.

## 🏗️ Project Architecture

```text
       Salesforce User
              |
              v
       Vehicle Order
              |
              v
       Apex Trigger
              |
              v
       Trigger Handler Class
              |
              v
       Stock Availability Check
              |
              v
       Order Processing
              |
              v
       Batch Apex
              |
              v
       Scheduled Apex
              |
              v
       Automated Processing
```

## 📂 Project Structure

```text
WhatNextVisionMotors/
│
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           │   ├── VehicleOrderTriggerHandler.cls
│           │   ├── VehicleOrderBatch.cls
│           │   └── VehicleOrderBatchScheduler.cls
│           │
│           ├── triggers/
│           │   └── VehicleOrderTrigger.trigger
│           │
│           └── objects/
│
├── manifest/
│   └── package.xml
│
├── .gitignore
├── sfdx-project.json
└── README.md
```

## 🔄 Project Workflow

1. A user creates or updates a vehicle order.
2. The Apex trigger executes automatically.
3. The trigger handler validates the order.
4. Stock availability is checked.
5. Valid orders proceed through the order-processing logic.
6. Batch Apex processes eligible records.
7. Scheduled Apex automatically launches the batch job.

## 🧪 Testing and Validation

The project can be tested using:

- Salesforce Developer Console.
- Execute Anonymous Window.
- Apex test classes.
- Salesforce Debug Logs.
- Scheduled Jobs in Salesforce Setup.

Testing should verify stock validation, order processing, batch execution, and scheduled job execution.

## 🚀 Future Enhancements

- Develop a Lightning Web Component dashboard.
- Add vehicle inventory reports.
- Implement email notifications for order status.
- Add customer order tracking.
- Improve error handling and logging.
- Develop automated test coverage for all Apex components.

## 📚 Learning Outcomes

Through this project, the following Salesforce development concepts are demonstrated:

- Apex Classes and Objects.
- Apex Triggers.
- Trigger Handler Pattern.
- SOQL Queries.
- Batch Apex.
- Scheduled Apex.
- Salesforce Metadata Management.
- Version Control using Git and GitHub.
## 📸 Project Screenshots

### Salesforce Home Page
![Salesforce Homepage](Screenshots/Screenshots/Salesforce_Homepage.png)

### Vehicle Management
![Vehicle Object](Screenshots/Screenshots/Vehicle_Object.png)

### Vehicle Dealer Management
![Vehicle Dealer](Screenshots/Screenshots/Vehicle_Dealer.png)

### Vehicle Customer Management
![Vehicle Customer](Screenshots/Screenshots/Vehicle_Customer.png)

### Vehicle Order Management
![Vehicle Order](Screenshots/Screenshots/Vehicle_Order.png)

### Vehicle Test Drive
![Vehicle Test Drive](Screenshots/Screenshots/Vehicle_Test_Drive.png)

### Vehicle Service Request
![Vehicle Service Request](Screenshots/Screenshots/Vehicle_Service_Request.png)

## 👩‍💻 Author

**Sabiya Kousar**

Computer Science and Engineering

GitHub: [ParnapalliSabiyaKousar](https://github.com/ParnapalliSabiyaKousar)


⭐ If you find this project useful, feel free to explore the repository and learn from its implementation.



