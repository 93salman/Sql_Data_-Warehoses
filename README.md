```mermaid
flowchart LR
    %% تعريف الأنماط والألوان المطابقة للصورة
    classDef container fill:#F3F4F6,stroke:#D1D5DB,stroke-width:2px,color:#111827,font-weight:bold
    classDef bronze fill:#E6C29F,stroke:#B8860B,stroke-width:1px,color:#111827
    classDef silver fill:#D1D5DB,stroke:#6B7280,stroke-width:1px,color:#111827
    classDef gold fill:#FDE68A,stroke:#D97706,stroke-width:1px,color:#111827
    classDef item fill:#FFFFFF,stroke:#9CA3AF,stroke-width:1px,color:#374151

    subgraph Sources ["<b>Sources</b><br/>(CSV Files in Folders)"]
        direction TB
        CRM["📁 <b>CRM</b>"]:::item
        ERP["📁 <b>ERP</b>"]:::item
    end

    subgraph DWH ["<b>Data Warehouse (SQL Server)</b>"]
        direction LR
        subgraph Bronze ["<b>Bronze Layer</b>"]
            direction TB
            B_DB[("🗄️ <b>Raw Data</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> None<br/><b>Model:</b> None (as-is)")]:::bronze
        end

        subgraph Silver ["<b>Silver Layer</b>"]
            direction TB
            S_DB[("🗄️ <b>Cleaned & Standardized</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> Cleansing,<br/>Normalization, Enrichment")]:::silver
        end

        subgraph Gold ["<b>Gold Layer</b>"]
            direction TB
            G_DB[("🗄️ <b>Business-Ready Data</b><br/>───────────────<br/><b>Object Type:</b> Views<br/><b>Load:</b> No Load<br/><b>Transformations:</b> Integrations,<br/>Aggregations, Business Logic<br/><b>Model:</b> Star Schema / Flat")]:::gold
        end

        B_DB ==> S_DB ==> G_DB
    end

    subgraph Consume ["<b>Consume</b>"]
        direction TB
        BI["📊 <b>BI & Reporting</b>"]:::item
        SQL["🔍 <b>Ad-Hoc SQL Queries</b>"]:::item
        ML["🤖 <b>Machine Learning</b>"]:::item
    end

    Sources ==> DWH
    DWH ==> Consume

    class Sources,DWH,Consume container
```
```mermaid
flowchart LR
    %% تعريف الأنماط والألوان المطابقة للصورة
    classDef container fill:#F3F4F6,stroke:#D1D5DB,stroke-width:2px,color:#111827,font-weight:bold
    classDef bronze fill:#E6C29F,stroke:#B8860B,stroke-width:1px,color:#111827
    classDef silver fill:#D1D5DB,stroke:#6B7280,stroke-width:1px,color:#111827
    classDef gold fill:#FDE68A,stroke:#D97706,stroke-width:1px,color:#111827
    classDef item fill:#FFFFFF,stroke:#9CA3AF,stroke-width:1px,color:#374151

    subgraph Sources ["<b>Sources</b><br/>(CSV Files in Folders)"]
        direction TB
        CRM["📁 <b>CRM</b>"]:::item
        ERP["📁 <b>ERP</b>"]:::item
    end

    subgraph DWH ["<b>Data Warehouse (SQL Server)</b>"]
        direction LR
        subgraph Bronze ["<b>Bronze Layer</b>"]
            direction TB
            B_DB[("🗄️ <b>Raw Data</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> None<br/><b>Model:</b> None (as-is)")]:::bronze
        end

        subgraph Silver ["<b>Silver Layer</b>"]
            direction TB
            S_DB[("🗄️ <b>Cleaned & Standardized</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> Cleansing,<br/>Normalization, Enrichment")]:::silver
        end

        subgraph Gold ["<b>Gold Layer</b>"]
            direction TB
            G_DB[("🗄️ <b>Business-Ready Data</b><br/>───────────────<br/><b>Object Type:</b> Views<br/><b>Load:</b> No Load<br/><b>Transformations:</b> Integrations,<br/>Aggregations, Business Logic<br/><b>Model:</b> Star Schema / Flat")]:::gold
        end

        B_DB ==> S_DB ==> G_DB
    end

    subgraph Consume ["<b>Consume</b>"]
        direction TB
        BI["📊 <b>BI & Reporting</b>"]:::item
        SQL["🔍 <b>Ad-Hoc SQL Queries</b>"]:::item
        ML["🤖 <b>Machine Learning</b>"]:::item
    end

    Sources ==> DWH
    DWH ==> Consume

    class Sources,DWH,Consume container
```
# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository! 🚀  
This project demonstrates a comprehensive data warehousing and analytics solution, from building a data warehouse to generating actionable insights.

---

## 🏗️ Data Architecture

The data architecture for this project follows Medallion Architecture **Bronze**, **Silver**, and **Gold** layers:

```mermaid
flowchart LR
    classDef container fill:#F3F4F6,stroke:#D1D5DB,stroke-width:2px,color:#111827,font-weight:bold
    classDef bronze fill:#E6C29F,stroke:#B8860B,stroke-width:1px,color:#111827
    classDef silver fill:#D1D5DB,stroke:#6B7280,stroke-width:1px,color:#111827
    classDef gold fill:#FDE68A,stroke:#D97706,stroke-width:1px,color:#111827
    classDef item fill:#FFFFFF,stroke:#9CA3AF,stroke-width:1px,color:#374151

    subgraph Sources ["<b>Sources</b><br/>(CSV Files in Folders)"]
        direction TB
        CRM["📁 <b>CRM</b>"]:::item
        ERP["📁 <b>ERP</b>"]:::item
    end

    subgraph DWH ["<b>Data Warehouse (SQL Server)</b>"]
        direction LR
        subgraph Bronze ["<b>Bronze Layer</b>"]
            direction TB
            B_DB[("🗄️ <b>Raw Data</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> None<br/><b>Model:</b> None (as-is)")]:::bronze
        end

        subgraph Silver ["<b>Silver Layer</b>"]
            direction TB
            S_DB[("🗄️ <b>Cleaned & Standardized</b><br/>───────────────<br/><b>Object Type:</b> Tables<br/><b>Load:</b> Batch, Full Load<br/><b>Transformations:</b> Cleansing,<br/>Normalization, Enrichment")]:::silver
        end

        subgraph Gold ["<b>Gold Layer</b>"]
            direction TB
            G_DB[("🗄️ <b>Business-Ready Data</b><br/>───────────────<br/><b>Object Type:</b> Views<br/><b>Load:</b> No Load<br/><b>Transformations:</b> Integrations,<br/>Aggregations, Business Logic<br/><b>Model:</b> Star Schema / Flat")]:::gold
        end

        B_DB ==> S_DB ==> G_DB
    end

    subgraph Consume ["<b>Consume</b>"]
        direction TB
        BI["📊 <b>BI & Reporting</b>"]:::item
        SQL["🔍 <b>Ad-Hoc SQL Queries</b>"]:::item
        ML["🤖 <b>Machine Learning</b>"]:::item
    end

    Sources ==> DWH
    DWH ==> Consume

    class Sources,DWH,Consume container
```

1. **Bronze Layer**: Stores raw data as-is from the source systems. Data is ingested from CSV Files into SQL Server Database.
2. **Silver Layer**: This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.
3. **Gold Layer**: Houses business-ready data modeled into a star schema required for reporting and analytics.

---

## 📖 Project Overview

This project involves:

1. **Data Architecture**: Designing a Modern Data Warehouse Using Medallion Architecture **Bronze**, **Silver**, and **Gold** layers.
2. **ETL Pipelines**: Extracting, transforming, and loading data from source systems into the warehouse.
3. **Data Modeling**: Developing fact and dimension tables optimized for analytical queries.
4. **Analytics & Reporting**: Creating SQL-based reports and dashboards for actionable insights.

---

## 🛠️ Important Links & Tools

* **[Datasets](datasets/)**: Access to the project dataset (csv files).
* **[SQL Server Express](https://microsoft.com)**: Lightweight server for hosting your SQL database.
* **[SQL Server Management Studio (SSMS)](https://microsoft.com)**: GUI for managing and interacting with databases.
* **[Git Repository](https://github.com)**: Set up a GitHub account and repository to manage, version, and collaborate on your code efficiently.
* **[DrawIO](https://drawio.com)**: Design data architecture, models, flows, and diagrams.

---

## 🚀 Project Requirements

### Building the Data Warehouse (Data Engineering)

#### Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

#### Specifications
* **Data Sources**: Import data from two source systems (ERP and CRM) provided as CSV files.
* **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
* **Integration**: Combine both sources into a single, user-friendly data model designed for analytical queries.
* **Scope**: Focus on the latest dataset only; historization of data is not required.
* **Documentation**: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

---

### BI: Analytics & Reporting (Data Analysis)

#### Objective
Develop SQL-based analytics to deliver detailed insights into:
* **Customer Behavior**
* **Product Performance**
* **Sales Trends**

These insights empower stakeholders with key business metrics, enabling strategic decision-making.

---

## 📂 Repository Structure

```text
data-warehouse-project/
│
├── datasets/                           # Raw datasets used for the project (ERP and CRM)
│
├── docs/                               # Project documentation and architecture details
│   ├── data_architecture.png           # Shows the project's architecture
│   ├── data_catalog.md                 # Catalog of datasets, including field descriptions and metadata
│   ├── data_flow.png                   # Diagram for the data flow
│   ├── data_models.png                 # Data models (star schema)
│   └── naming-conventions.md           # Consistent naming guidelines for tables, columns, and files
│
├── scripts/                            # SQL scripts for ETL and transformations
│   ├── bronze/                         # Scripts for extracting and loading raw data
│   ├── silver/                         # Scripts for cleaning and transforming data
│   └── gold/                           # Scripts for creating analytical models
│
├── tests/                              # Test scripts and quality files
│
├── README.md                           # Project overview and instructions
└── LICENSE                             # License information for the repository
```

---

## 🛡️ License

This project is licensed under the [MIT License](LICENSE). You are free to use, modify, and share this project with proper attribution.
