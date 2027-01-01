# 💄 Luxury Beauty Pop-Up Events KPI Analysis
 
> A Business Intelligence case study of 2,133 global luxury beauty pop-up events: where revenue comes from, what is linked to sell-through, and which common KPIs can mislead.
 
🔗 **[Live Dashboard](https://app.powerbi.com/view?r=eyJrIjoiZmMxZmUyNDUtOWIxNC00ODM5LTk4ZTAtYWZlYzM1ZWU5M2FkIiwidCI6IjljY2U2ZmE0LThlMzktNDVhMC04ZTA4LWM1Y2FjMzNmY2ExYiJ9)** &nbsp;|&nbsp; 📄 **[Presentation Deck](PopUp%20Events%20Analysis.pdf)** &nbsp;|&nbsp; 🗄️ **[SQL Scripts]([sql/](https://github.com/Azizah-space/luxury-beauty-pop-up-analysis/tree/main/sql)**
 
![Executive Overview](dashboard-screenshots/Executive%20Overview.png)
 
## 📌 Project Snapshot
 
| Total Revenue | Events | Brands | Cities | Regions |
|:-:|:-:|:-:|:-:|:-:|
| **$378.11M** | **2,133** | **24** | **25** | **5** |
 
**Tools:** PostgreSQL · Power BI · Excel  
**Data:** Public Kaggle dataset, Feb 2024 to Aug 2025
 
## 🔍 Key Findings
 
| Business Question | Finding |
|---|---|
| Which locations and regions earn the most? | Total revenue is evenly spread, but **Europe** and **Art/Design District** lead per event ($208K each). **Flash Events** lead among formats ($202K). |
| What is linked to sell-through? | Format shows the clearest gap: **38%** of Mobile Truck events miss 70% sell-through, compared with **48%** of Shop-in-Shop events. |
| Which regions show untapped demand? | None clearly. Regional sell-through differs by only 1.3 points, within statistical noise. |
| What is the optimal duration? | The data shows none. Revenue per event barely changes with duration (r = 0.04), so revenue per day favors short events. |
| Does high traffic mean high sales? | No meaningful relationship between footfall and units sold (r = -0.002). |
 
## 💡 Recommendations
 
1. **Test the format effect.** Pilot Mobile Truck and Flash formats in 2 low sell-through markets, and compare them with Mall Kiosk or Shop-in-Shop.
2. **Drop footfall as a location KPI.** Judge locations by revenue per event and units sold.
3. **Rank events per event, not per day.** Use medians, and compare formats within the same duration band.
4. **Audit the 913 events (43%) below 70% sell-through** by brand, location, and format.
 
## 📊 Dashboard
 
**Performance Dashboard**
 
![Performance Dashboard](dashboard-screenshots/Performance%20Dashboard.png)
 
**Operational Dashboard**
 
![Operational Dashboard](dashboard-screenshots/Operational%20Dashboard.png)
 
## ⚙️ Workflow
 
| Step | Script |
|---|---|
| Table setup | [`01_create_table.sql`](sql/01_create_table.sql) |
| Data quality checks | [`02_data_quality_check.sql`](sql/02_data_quality_check.sql) |
| Cleaning: city encoding, missing values, event status | [`03_data_cleaning.sql`](sql/03_data_cleaning.sql) |
| Derived metrics view | [`04_derived_metrics.sql`](sql/04_derived_metrics.sql) |
| Revenue by region | [`05_revenue_by_region.sql`](sql/05_revenue_by_region.sql) |
| Event format and duration | [`06_event_type_matrix.sql`](sql/06_event_type_matrix.sql) |
| Location, footfall, conversion | [`07_location_footfall_conversion.sql`](sql/07_location_footfall_conversion.sql) |
| Underperforming events | [`08_underperforming_events.sql`](sql/08_underperforming_events.sql) |
 
## 🧮 Metric Definitions
 
- **Revenue** = price × units sold
- **Revenue per day** = revenue ÷ lease length in days
- **Conversion rate** = units sold ÷ (average daily footfall × lease length). The median is 3.1%, while the 6.31% average is pulled up by short events.
- **Performance flag** (sell-through): Good ≥ 70%, Needs Review 60% to < 70%, Below Average 40% to < 60%, Critical < 40%
 
## ⚠️ Limitations
 
- Findings are associations from a public dataset, not proof of cause.
- There is no stock or cost data, so unmet demand, profit, and financial impact are not estimated.
- Feb 2024 and Jun to Aug 2025 are partial months.
- 36 events without an end date and 47 with an unknown city are kept.
 
## 👩‍💻 Author
 
**Azizah Awal Fitrah**  
📧 azizahawalfitrah@gmail.com
 
