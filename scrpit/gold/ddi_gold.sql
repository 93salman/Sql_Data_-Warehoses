/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates views for the Gold layer in the data warehouse. 
    The Gold layer represents the final dimension and fact tables (Star Schema).

    Each view performs transformations and combines data from the Silver layer 
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These views can be queried directly for analytics and reporting.
===============================================================================
*/

-- ============================================================================
-- 1. فحص تكرار العملاء قبل بناء البُعد | Customer Uniqueness Check
-- الهدف: التأكد من عدم وجود تكرار في cst_id بعد دمج جداول CRM وERP
-- ============================================================================
SELECT cst_id, COUNT(*) FROM 
(
    SELECT 
        ci.cst_id,
        ci.cst_key,
        ci.cst_firstname,
        ci.cst_lastname,
        ci.cst_marital_status,
        ci.cst_gndr,
        ci.cst_create_date,
        ca.bdate,
        ca.gen,
        la.cntry
    FROM SILVER.crm_cust_info ci 
    LEFT JOIN SILVER.erp_cust_az12 ca 
        ON ci.cst_key = ca.cid
    LEFT JOIN SILVER.erp_loc_a101 la 
        ON ci.cst_key = la.cid
) t
GROUP BY cst_id 
HAVING COUNT(*) > 1; -- أي نتيجة هنا تعني وجود تكرار | Any row indicates duplicate keys

-- ============================================================================
-- 2. إنشاء بُعد العملاء | Create Customer Dimension View (gold.dim_customers)
-- يدمج بيانات CRM مع ERP ويولّد مفتاحاً بديلاً (Surrogate Key) للتحليل
-- ============================================================================
CREATE VIEW gold.dim_customers AS 
SELECT 
    ROW_NUMBER() OVER (ORDER BY cst_id) AS customer_Key, -- Surrogate key / مفتاح بديل تسلسلي
    ci.cst_id AS customer_id,
    ci.cst_key AS customer_number,
    ci.cst_firstname AS first_name,
    ci.cst_lastname AS last_name,
    la.cntry AS country,
    ci.cst_marital_status AS marital_status,
    -- CRM هو المصدر المرجعي للجنس؛ وعند غيابه نرجع إلى ERP ثم 'n/a'
    -- CRM is the master source for gender; fallback to ERP, then 'n/a'
    CASE
        WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr
        ELSE COALESCE(ca.gen, 'n/a')
    END AS gender,
    ca.bdate AS birthdate,
    ci.cst_create_date AS create_date
FROM SILVER.crm_cust_info ci 
LEFT JOIN SILVER.erp_cust_az12 ca 
    ON ci.cst_key = ca.cid
LEFT JOIN SILVER.erp_loc_a101 la 
    ON ci.cst_key = la.cid;

-- التحقق من القيم الموحدة للجنس | Verify standardized gender values
SELECT DISTINCT gender FROM GOLD.dim_customers;

-- ----------------------------------------------------------------------------
-- الانتقال إلى جدول/بُعد المنتجات | Moving to Product Dimension
-- ----------------------------------------------------------------------------

-- فحص السجلات الحالية (غير التاريخية) للمنتجات حيث prd_end_dt IS NULL
-- Check active/current product records (SCD Type 2 current rows)
SELECT
    pn.prd_id,
    pn.cat_id,
    pn.prd_key,
    pn.prd_nm,
    pn.prd_cost,
    pn.prd_line,
    pn.prd_start_dt,
    pn.prd_end_dt
FROM silver.crm_prd_info pn
WHERE prd_end_dt IS NULL;

-- فحص تفرد prd_key بعد الدمج مع تصنيف ERP | Verify prd_key uniqueness
SELECT prd_key, COUNT(*) FROM (
    SELECT
        pn.prd_id,
        pn.cat_id,
        pn.prd_key,
        pn.prd_nm,
        pn.prd_cost,
        pn.prd_line,
        pn.prd_start_dt,
        pn.prd_end_dt,
        pc.cat,
        pc.subcat,
        PC.maintenance
    FROM silver.crm_prd_info pn
    LEFT JOIN silver.erp_px_cat_g1v2 pc
        ON pn.cat_id = pc.id
    WHERE prd_end_dt IS NULL 
) t
GROUP BY prd_key 
HAVING COUNT(*) > 1;

-- ============================================================================
-- 3. إنشاء بُعد المنتجات | Create Product Dimension View (gold.dim_products)
-- يعرض النسخة النشطة من كل منتج مدموجة مع الفئة والتصنيف الفرعي
-- ============================================================================
CREATE VIEW gold.dim_products AS 
SELECT
    ROW_NUMBER() OVER (ORDER BY pn.prd_start_dt, pn.prd_key) AS product_key, -- Surrogate key
    pn.prd_id AS product_id,
    pn.prd_key AS product_number,
    pn.prd_nm AS product_name,
    pn.cat_id AS category_id,
    pc.cat AS category,
    pc.subcat AS subcategory,
    pc.maintenance,
    pn.prd_cost AS cost,
    pn.prd_line AS product_line,
    pn.prd_start_dt AS start_date
FROM silver.crm_prd_info pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
    ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL;

-- معاينة بُعد المنتجات | Preview dim_products
SELECT * FROM GOLD.dim_products;

-- ----------------------------------------------------------------------------
-- الانتقال إلى جدول الحقائق | Moving to Sales Fact View
-- ----------------------------------------------------------------------------

-- ============================================================================
-- 4. إنشاء جدول الحقائق | Create Sales Fact View (gold.fact_sales)
-- يربط المبيعات بالمفاتيح البديلة (Surrogate Keys) للأبعاد لضمان سلامة النموذج
-- ============================================================================
CREATE VIEW gold.fact_sales AS 
SELECT
    sd.sls_ord_num AS order_number,
    pr.product_key,
    cu.customer_key,
    sd.sls_order_dt AS order_date,
    sd.sls_ship_dt AS shipping_date,
    sd.sls_due_dt AS due_date,
    sd.sls_sales AS sales_amount,
    sd.sls_quantity AS quanity,
    sd.sls_price price
FROM silver.crm_sales_details sd  
LEFT JOIN GOLD.dim_products pr 
    ON sd.sls_prd_key = pr.product_number
LEFT JOIN GOLD.dim_customers cu 
    ON sd.sls_cust_id = cu.customer_id;

-- معاينة حقائق المبيعات | Preview fact_sales
SELECT * FROM GOLD.fact_sales;

-- ----------------------------------------------------------------------------
-- 5. فحص سلامة الربط المرجعي | Referential Integrity / Orphan Check
-- ----------------------------------------------------------------------------
SELECT * 
FROM GOLD.fact_sales f
LEFT JOIN GOLD.dim_customers C 
    ON C.customer_Key = F.customer_Key
LEFT JOIN GOLD.dim_products P 
    ON P.product_key = F.customer_Key -- تنبيه: يُفترض ربطها بـ F.product_key عند الفحص الفعلي
WHERE C.customer_Key IS NULL;
