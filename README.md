## Digital Marketing Campaign Performance Analysis

Analyzing digital marketing performance, campaign efficiency, and conversion trends using SQL and Power BI to derive actionable business insights.

### Objective

Identify which campaigns and marketing categories generate the most revenue, acquire customers efficiently, and convert clicks and leads into orders.

### Tools

- **SQL (MySQL):** Business analysis and KPI calculations
- **Power BI:** KPI cards, campaign/category comparisons, funnel analysis, and performance trends
- **Excel/CSV:** Dataset review

### Dataset

The project uses a Digital marketing dataset. The analysis includes campaign, category, date, impressions, clicks, leads, orders, spend, revenue, and new customers.

### Analysis

- Overall performance and marketing KPIs
- Campaign revenue, spend, orders, leads, and customer acquisition
- ROAS and estimated CAC comparisons
- CTR, CPC, CPM, conversion rates, and AOV
- Category-level performance
- Date-based performance review

### Key Business Insights

- **YouTube Blogger** generated the highest campaign revenue (about **₹1.53 crore**) and the strongest ROAS (**3.77x**).
- **Influencer campaigns** led the categories in revenue (about **₹2.11 crore**) and ROAS (**2.54x**).
- **Facebook LAL** had very low ROAS (**0.11x**), indicating its revenue was far below its marketing spend in this dataset.
- Overall ROAS was approximately **1.40x**—about ₹1.40 in attributed revenue per ₹1 spent. This is revenue return, not profit.
- The funnel helps highlight where the journey from impressions to clicks, leads, and orders loses volume.

### Repository Contents

- `Marketing Raw Dataset.csv` — original data
- `Marketing Dataset.csv` — cleaned dataset used for analysis
- `SQL analysis.sql` — business-focused SQL queries
- `Marketing Data Analysis.pbix` — Power BI report
