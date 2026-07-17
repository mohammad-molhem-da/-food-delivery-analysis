# Food Delivery Order Cancellation Analysis — Findings

## Business Question
Why are approximately 32% of orders cancelled?

## Method
The analysis relied on a hypothesis-based approach, identifying potential reasons for the high order cancellation rate. Each hypothesis was tested individually. Before conducting any testing, the data was verified to be accurate and free from errors and outliers.

---

## Data Quality Summary

1. No NULL values in any row
2. No repeated primary keys
3. No duplicated rows
4. Referential integrity check: 0 orphaned rows found across all 5 relationships
5. Signup dates range from 2022-01-01 to 2023-12-01
6. Orders range from 2023-01-01 to 2024-05-15
7. Restaurant ratings range from 3.0 to 5.0
8. Item prices range from $5.04 to $40.00; full order values range from $5.04 to $120.00
9. Order status breakdown: Delivered 34.34% | Late 33.42% | Cancelled 32.24%

**Key data limitation identified:** `order_time` has no real time component (always recorded at 00:00:00 — only the date varies), and `delivery_time` contains only 2 distinct hour values across the entire dataset. This strongly limits any time-of-day analysis and is revisited in the conclusion below.

---

## Hypotheses Tested

### 1. City (restaurant location)
Cancellation rate across 6 cities ranged from **29.2% to 33.4%** — a narrow 4.2-point spread.
**Result: Ruled out.**

### 2. Restaurant Rating
Ratings were grouped into buckets (3.0–3.5, 3.5–4.0, 4.0–4.5, 4.5–5.0) to ensure adequate sample sizes. Cancellation rate ranged from **29.6% to 33.2%** — only a 3.6-point spread, with a very slight upward trend that is too small to be meaningful.
**Result: Ruled out.**

### 3. Time-of-Day (order_time)
Every order was recorded at hour 00:00:00 — no real time variation exists in this column.
**Result: Untestable due to a data limitation, not a finding of "no effect."**

### 4. Time-of-Day (delivery_time)
Only 2 distinct hour values (0 and 1) exist across the entire dataset, with cancellation rates of 32.0%–32.5% between them.
**Result: Untestable — insufficient variation to draw a conclusion.**

### 5. Day of Week
Cancellation rate by day of week ranged from **30.0% to 34.3%** — a 4.3-point spread.
**Result: Ruled out.**

### 6. Number of Distinct Items per Order
Cancellation rate ranged from **31.1% to 33.7%** across order complexity levels.
**Result: Ruled out.**

### 7. Total Quantity per Order
Cancellation rate stayed within **29.7%–35.3%** for order sizes of 1–11 items (reliable sample sizes of 54–749 orders per group). One outlier group (12 items, 62.5% cancel rate) was based on only 16 orders and was excluded as statistically unreliable.
**Result: Ruled out.**

---

## Insight

Across seven testable factors — city, rating, day of week, order complexity, and order quantity — cancellation rate consistently stayed within a narrow band of roughly **29%–35%**, regardless of how the data was segmented. No factor showed a meaningful, sustained deviation from the overall ~32% baseline.

## Conclusion

After testing seven potential drivers of cancellation, none showed a meaningful relationship with cancellation rate. Every factor produced results within a narrow, consistent range, and two additional angles (time-of-day via both `order_time` and `delivery_time`) could not be tested at all due to a lack of realistic time variation in the data.

This dataset does not contain enough realistic signal to explain why approximately 32% of orders are cancelled. The most probable explanation is that cancellation status was randomly or artificially assigned during data generation, independent of the other recorded variables.
