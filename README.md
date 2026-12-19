# Email Marketing Campaign Performance Dashboard (SQL + Excel)

An end-to-end marketing analytics project using **PostgreSQL** for data modeling, KPI calculation, and exploratory analysis, paired with an interactive **Microsoft Excel** dashboard (`2024–2025`).

## Dashboard Preview

![Email Marketing Campaign Performance Dashboard](Screenshot/dashboard.jpg)

> *Update `Screenshot/dashboard.png` above to match the exact filename inside your `Screenshot/` folder.*

---

## Tech Stack
* **Database & SQL:** PostgreSQL (pgAdmin) — CTEs, Window Functions (`RANK() OVER`), Date Functions (`DATE_PART`, `DATE_TRUNC`, `TO_CHAR`), Aggregations
* **Dashboard & Reporting:** Microsoft Excel — PivotTables, Interactive `Years` Slicer (`2024`, `2025`), KPI Cards, Charts

---

## Database Schema

Table: `email_campaigns`

| Column | Type | Description |
| :--- | :--- | :--- |
| `campaign_id` | `VARCHAR(50)` (PK) | Unique campaign identifier |
| `send_datetime` | `TIMESTAMP` | Campaign send date and time |
| `campaign_type` | `VARCHAR(50)` | Category (*Newsletter*, *Product Launch*, *Promotional*, *Seasonal*, *Re-engagement*) |
| `subject_line_style` | `VARCHAR(50)` | Subject line style tested |
| `audience_segment` | `VARCHAR(50)` | Target subscriber segment |
| `emails_sent` | `INTEGER` | Total emails sent |
| `emails_delivered` | `INTEGER` | Total emails delivered |
| `unique_opens` | `INTEGER` | Unique subscriber opens |
| `unique_clicks` | `INTEGER` | Unique subscriber clicks |
| `conversions` | `INTEGER` | Total conversions |
| `revenue` | `NUMERIC(10, 2)` | Revenue generated |
| `unsubscribes` | `INTEGER` | Total unsubscribes |

---

## Business Questions Answered in SQL (`SQL/`)

1. **Core KPIs & 2-Year Trend:** Calculated Open Rate, CTR, CTOR, Conversion Rate, and Revenue per Email Delivered across years using `DATE_PART('year', send_datetime)`.
2. **Campaign Type & Subject Line Performance:** Used CTEs and `RANK() OVER (...)` to rank `campaign_type` and `subject_line_style` combinations across open rate, CTR, CTOR, and revenue per email delivered.
3. **Audience Segment & Re-engagement Analysis:** Compared segments across engagement, revenue efficiency, and `unsubscribes_rate`.
4. **Optimal Send Day & Hour:** Evaluated open rates by day of week (`TO_CHAR`) and hour of day (`DATE_PART('hour', send_datetime)`).
5. **Send Frequency vs. List Health:** Grouped sends by week (`DATE_TRUNC('week', send_datetime)`) to analyze how `campaigns_per_week` affects open rate, CTR, unsubscribe rate, and weekly revenue.

---

## Key Performance Indicators (Dashboard Overview)

| KPI | Card Label | Overall | 2024 | SQL Formula |
| :--- | :--- | :---: | :---: | :--- |
| Average Open Rate | `Avg. Open Rate` | **35.04%** | 34.77% | `AVG(unique_opens) * 100.0 / AVG(emails_delivered)` |
| Click-Through Rate | `CTR` | **3.46%** | 3.44% | `AVG(unique_clicks) * 100.0 / AVG(emails_delivered)` |
| Click-to-Open Rate | `CTOR` | **9.87%** | 9.89% | `AVG(unique_clicks) * 100.0 / AVG(unique_opens)` |
| Conversion Rate | `CVR` | **0.13%** | 0.14% | `AVG(conversions) * 100.0 / AVG(emails_delivered)` |
| Revenue per Email Delivered | `Rev / Delivered` | **5.71%** *(verify unit)* | 5.73% | `AVG(revenue) / AVG(emails_delivered)` |

---

## Key Insights & Top 3 Recommendations

1. **Close the Post-Click Conversion Gap (`0.13%` CVR):**  
   Engagement is healthy (**35.04%** Avg. Open Rate, **3.46%** CTR, **9.87%** CTOR), showing that subject lines and email content work—the drop-off happens *after* the click. **Action:** Deep-link CTAs directly to product/checkout pages, align landing-page messaging with email offers, and streamline mobile checkout.
2. **Monetize High-Open Newsletters & Scale Product Launches:**  
   **Newsletters** lead unique opens (~22.9K) yet average only **1,344** in revenue, whereas **Product Launch** drives **6,389** (~**4.8×** higher), followed by **Seasonal** (**4,254**) and **Promotional** (**3,349**). **Action:** Increase Product Launch/Seasonal mix and add direct product CTAs inside Newsletters.
3. **Rebuild Low-ROI Re-engagement Campaigns:**  
   **Re-engagement** averages just **3,647** unique opens and **555** in revenue (**91% lower** than Product Launch). **Action:** Replace frequent blasts with a targeted 1–2 email win-back offer and suppress chronic non-openers to protect list health.

---

## Repository Structure

```text
email_marketing_campaign_dashboard/
├── Excel/          # Excel workbook (Dashboard, Analyze, email_campaigns)
├── SQL/            # PostgreSQL schema & Q1–Q5 analysis queries
├── Screenshot/     # Dashboard screenshot(s)
└── README.md
```

---

## How to Run

1. **SQL Analysis:** Open the `.sql` file inside `SQL/` and run it in PostgreSQL / pgAdmin after loading the dataset into `email_campaigns`.
2. **Excel Dashboard:** Download and open `email_campaigns.xlsx` from `Excel/` in Microsoft Excel, and use the **Years** slicer (`2024` / `2025`) on the `Dashboard` tab to filter metrics dynamically.
