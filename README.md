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
