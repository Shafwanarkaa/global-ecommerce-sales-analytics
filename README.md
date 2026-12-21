# Global E-Commerce Sales & Profitability Analytics

An end-to-end data analysis project processing **51,257 e-commerce transaction records** (25,026 unique orders across 2011–2014) covering data preparation in Microsoft Excel, relational querying in MySQL, interactive dashboarding in Power BI, and an executive business insights report.

---

## Project Objectives
- Evaluate overall revenue, profit margin, order volume, and discounting performance.
- Identify top- and under-performing markets, regions, product categories, and customer segments.
- Detect seasonal sales trends and loss-making transactions (`profit < 0`) to formulate actionable business recommendations.

---

## Key Metrics & Findings

| Metric / Dimension | Result |
| :--- | :--- |
| **Total Sales** | **$12,632,373** ($12.63M) |
| **Total Profit** | **$1,467,498** ($1.47M / ~11.62% profit margin) |
| **Total Unique Orders** | **25,026 orders** (51,257 line items) |
| **Average Discount** | **14.29%** |
| **Top Region & Market** | **Central** ($2.82M) & **APAC** (28.35% / $3.58M) |
| **Lowest Region & Market** | **Canada** ($66.3K) & **Africa** ($783.3K) |
| **Top Category & Products** | **Technology** (Apple, Cisco, Motorola, Nokia Smartphones & Canon Copiers) |
| **Top Customer Segment** | **Consumer** (50.99% of total profit / $748.25K) |
| **Seasonality Pattern** | Lowest dip in **February (~$0.55M)**, peaking in **Q4 Nov–Dec (~$1.6M)** |

---

## Tools & Methodology

1. **Data Cleaning & Aggregation (Microsoft Excel)**
   - Validated 51,257 rows across 21 columns (`order_id`, `order_date`, `ship_date`, `segment`, `market`, `region`, `category`, `sub_category`, `sales`, `quantity`, `discount`, `profit`, `shipping_cost`).
   - Built summary KPI tables, Top 5 Products by Sales, and Region-wise Sales breakdowns.

2. **SQL Exploration & Business Querying (MySQL)**
   - Queried `primeor_clean_sql` using `GROUP BY`, `SUM()`, `AVG()`, `ROUND()`, and `ORDER BY`.
   - Analyzed Top 10 Profitable Products, Top 10 Customers by Sales, Region-wise Total Sales, Category-wise Average Profit, Highest Discount Category, and Negative-Profit Orders (`WHERE profit < 0`).

3. **Interactive Visualization (Power BI)**
   - Designed an interactive dashboard featuring KPI scorecards, regional/market comparisons, monthly seasonality trends, category profitability, and dynamic slicers.

4. **Business Reporting**
   - Synthesized findings into a structured executive report with 4 strategic recommendations: optimizing discount thresholds, preparing Q4 inventory for Technology, retaining high-value Consumer accounts, and developing emerging markets (Canada & Africa).

---

## Repository Structure

```text
├── Excel_Analysis_Shafwan.xlsx                          # Cleaned dataset & Excel summary sheets
├── primeor_clean_csv.csv                                # Clean CSV dataset for SQL / BI ingestion
├── SQL_Queries_Shafwan.sql                              # MySQL queries for business analysis tasks
├── SQL_Analysis_Results.pdf                             # Query outputs and verification results
├── Power BI Dashboard - Shafwan Arka Putra.pbix         # Interactive Power BI report file
└── Final Business Insights Report - Shafwan Arka Putra.pdf # Executive summary & recommendations
