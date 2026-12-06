# 👔 HandsMen Threads
### Elevating the Art of Sophistication in Fashion

![Salesforce](https://img.shields.io/badge/Platform-Salesforce-blue)
![Technology](https://img.shields.io/badge/Technology-Apex%20%7C%20Flows-orange)
![Project](https://img.shields.io/badge/Project-B.Tech%20Capstone-green)
![Status](https://img.shields.io/badge/Status-Development-yellow)

## 📌 Project Overview

**HandsMen Threads** is a Salesforce-based fashion retail business management solution designed to streamline and improve business operations through automation and centralized data management.

The project focuses on managing customer information, fashion products, orders, inventory, and marketing campaigns within the Salesforce platform. It uses Salesforce Apex, Triggers, and Flows to automate important business processes, reduce manual work, and improve operational efficiency.

The solution aims to provide a structured approach to customer relationship management, order processing, inventory monitoring, and customer loyalty management.

## 🎯 Project Objectives

- Develop a centralized platform for managing fashion retail business operations.
- Maintain customer details and track customer loyalty status.
- Manage product information, pricing, and availability.
- Simplify order processing and order-related operations.
- Monitor inventory levels and identify low-stock products.
- Automate business processes using Salesforce Apex and Flows.
- Improve customer communication through automated email notifications.
- Maintain organized and accessible business records.

## 🚀 Key Features

### 1. Customer Management
- Maintain customer information.
- Store and manage customer records.
- Track customer purchase information.
- Manage customer loyalty status.

### 2. Product Management
- Maintain product information.
- Manage product details and pricing.
- Organize fashion products.

### 3. Order Management
- Maintain customer order records.
- Track order details and order status.
- Automate order-related processes.

### 4. Inventory Management
- Maintain product stock information.
- Track available stock quantities.
- Monitor inventory status.
- Support stock-related automation.

### 5. Marketing Campaign Management
- Maintain marketing campaign records.
- Organize campaign-related information.

### 6. Salesforce Automation
- Apex classes and triggers for business logic.
- Stock-related automation.
- Customer loyalty status automation.
- Order-related automation.
- Scheduled and record-triggered flows.

### 7. Email Notifications
- Order Confirmation Email.
- Low Stock Alert Email.
- Loyalty Program Email.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application development and data management |
| Salesforce Object Manager | Custom object and field configuration |
| Apex | Server-side business logic |
| Apex Triggers | Event-driven automation |
| Salesforce Flow Builder | Low-code process automation |
| Salesforce Email Templates | Automated email communication |
| GitHub | Source code management and documentation |

## 🏗️ Salesforce Data Model

The project includes the following five custom objects:

| S.No. | Custom Object | Purpose |
|---|---|---|
| 1 | HandsMen Customer | Customer information and loyalty details |
| 2 | HandsMen Product | Product information and pricing |
| 3 | HandsMen Order | Customer order management |
| 4 | Inventory | Product stock and warehouse information |
| 5 | Marketing Campaign | Marketing campaign information |

These objects form the core data structure of the HandsMen Threads application.

## ⚙️ Automation Components

### Apex Classes and Triggers

The repository contains the following Apex components:

| Component | Purpose |
|---|---|
| CustomerLoyaltyHandler.cls | Customer loyalty-related business logic |
| CustomerLoyaltyTrigger.trigger | Customer loyalty trigger |
| InventoryBatchJob.cls | Batch processing for inventory-related operations |
| InventoryStockTrigger.trigger | Inventory stock trigger |
| InventoryTriggerHandler.cls | Inventory trigger handling logic |
| OrderTrigger.trigger | Order-related trigger |
| OrderTriggerHandler.cls | Order-related business logic |

### Salesforce Flows

The project includes the following Flow configurations:

1. **Stock Alert Flow** – Supports automated low-stock notifications.
2. **Loyalty Status Update Flow** – Supports customer loyalty status updates.
3. **Order Confirmation Flow** – Supports order confirmation communication.

## 📧 Email Templates

The following email templates are maintained in the project:

- **Order Confirmation:** Communicates order confirmation to customers.
- **Low Stock Alert:** Provides notifications about low inventory.
- **Loyalty Program:** Supports customer loyalty-related communication.

## 📂 Repository Structure

```text
HandsMen-Threads/
│
├── apex/
│   ├── CustomerLoyaltyHandler.cls
│   ├── CustomerLoyaltyTrigger.trigger
│   ├── InventoryBatchJob.cls
│   ├── InventoryStockTrigger.trigger
│   ├── InventoryTriggerHandler.cls
│   ├── OrderTrigger.trigger
│   ├── OrderTriggerHandler.cls
│   └── README.md
│
├── documentation/
│   ├── Problem Statement Document.pdf
│   ├── Project Implementation Document.pdf
│   ├── Demo Video.md
│   └── README.md
│
├── email-templates/
│   ├── Low-Stock-Alert.md
│   ├── Loyalty-Program.md
│   ├── Order-Confirmation.html
│   └── README.md
│
├── flows/
│   ├── Loyalty Status Update Flow.png
│   ├── Order Confirmation Flow.png
│   ├── Stock Alert Flow.png
│   └── README.md
│
├── objects/
│   ├── HandsMen Customer
│   ├── HandsMen Order
│   ├── HandsMen Product
│   ├── Inventory
│   ├── Marketing Campaign
│   └── README.md
│
├── screenshots/
│   ├── Apex Class.png
│   ├── Apex Trigger.png
│   ├── Customer Object.png
│   ├── Email Template.png
│   ├── Inventory Object.png
│   ├── Loyalty Status Update Flow.png
│   ├── Marketing campaign.png
│   ├── Order Object.png
│   ├── Product Object.png
│   ├── Salesforce Home.png
│   ├── Sample record.png
│   ├── Stock Alert Flow.png
│   └── README.md
│
└── README.md
```

## 📸 Project Screenshots

The `screenshots/` directory contains visual documentation of the Salesforce implementation, including:

- Salesforce application interface.
- Custom objects and field configurations.
- Apex classes and triggers.
- Email templates.
- Salesforce automation flows.
- Sample records.

## 🎥 Project Demonstration

A demonstration video explaining the project implementation, features, and Salesforce automation is available in the `documentation/` folder.

## 💡 Benefits of the Project

- Centralized management of fashion retail information.
- Reduced manual work through automation.
- Improved visibility into inventory information.
- Organized customer and order management.
- Better customer engagement through email communication.
- Structured business data management using Salesforce.

## 🔮 Future Enhancements

- Integration with an online fashion shopping platform.
- Advanced sales and inventory analytics.
- AI-powered product recommendations.
- Advanced customer segmentation.
- Interactive Salesforce dashboards and reports.
- Integration with external payment and delivery services.

## 👨‍💻 Project Information

**Project Name:** HandsMen Threads – Elevating the Art of Sophistication in Fashion

**Project Type:** B.Tech Final-Year Capstone Project

**Domain:** Salesforce CRM and Business Process Automation

**Platform:** Salesforce

**Repository:** GitHub

## 📜 License

This project is developed for academic and educational purposes.
