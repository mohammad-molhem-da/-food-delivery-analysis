# Food Delivery Order Cancellation Analysis

##  Project Overview
This project investigates cancellation patterns in a food delivery platform's order data using SQL. The goal is not just to write queries, but to think like an analyst — forming hypotheses, testing them systematically against the data, and drawing honest, evidence-based conclusions.

##  Business Question
**Why are approximately 32% of orders being cancelled?**

This project tests multiple potential drivers of cancellation to identify which factors matter — and which don't.

##  Tools Used
- MySQL (CTEs, subqueries, joins, aggregate functions, CASE statements)

##  Database Structure
The database contains 5 tables: `customers`, `restaurants`, `orders`, `menu_items`, and `order_items`.

 Full schema documentation (table descriptions, columns, relationships):  [docs/schema.md](docs/schema.md)

**Key relationships:**
- One customer → many orders
- One restaurant → many orders, many menu items
- Orders and menu items connect through `order_items` (many-to-many)

##  Investigation Process
The analysis followed a hypothesis-driven approach, testing seven potential drivers of cancellation:

| Factor | Result |
|---|---|
| City | Ruled out (29.2%–33.4% range) |
| Restaurant rating | Ruled out (29.6%–33.2% range) |
| Time-of-day (order_time) | Untestable — no real time component in the data |
| Time-of-day (delivery_time) | Untestable — insufficient hour variation |
| Day of week | Ruled out (30.0%–34.3% range) |
| Distinct items per order | Ruled out (31.1%–33.7% range) |
| Total quantity per order | Ruled out (29.7%–35.3% range) |

 Full write-up of findings, insight, and conclusion: [findings/insights.md](findings/insights.md)


##  Key Findings (Summary)
- None of the seven tested factors showed a meaningful relationship with cancellation rate — all stayed within a narrow ~29%–35% band
- Two time-based angles could not be tested at all, due to a data quality limitation: `order_time` has no real time component, and `delivery_time` shows almost no variation
- The consistent lack of variation across every factor, combined with the timestamp issue, suggests this dataset was likely synthetically generated, with cancellation status assigned largely independent of the other recorded fields
- **Conclusion:** this dataset does not contain enough realistic signal to explain the ~32% cancellation rate — a valid and honestly-reported finding in itself
