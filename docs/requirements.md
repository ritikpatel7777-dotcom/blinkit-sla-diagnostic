Requirements & KPI Definition — Blinkit Delivery SLA Diagnostic


1. Stakeholder Grid

Stakeholder                  | Interest      | Influence                      | Quadrant       | Engagement / Action
-----------------------------+---------------+--------------------------------+----------------+-------------------------------------------------------------------------------------------------------------------------
Regional Operations Director | Cares a lot   | Can change, approve or block it | Manage Closely | Align on KPI rules, review bottleneck clusters and hour bands weekly, and decide on rider, staffing, or promotion actions; owns official SLA compliance target and weekly decision outcomes.
Dark-Store Cluster Managers | Cares a lot   | Can change, approve or block it | Manage Closely | Share cluster- and hour-band-level performance gaps to plan store staffing and order-prep execution.
Rider-Fleet Operations Lead  | Cares a lot   | Can change, approve or block it | Manage Closely | Target rider capacity to problem clusters and peak hours instead of adding riders uniformly across all stores.
Finance / Cost Controlling Lead| Cares less   | Can change, approve or block it | Keep Satisfied | Review budget and cost impacts of targeted staffing/rider changes or promotion holds.
Data & Analytics Lead        | Cares a lot   | Cannot change the work          | Keep Informed  | Verify blinkit_sla.db rules (delivery_minutes <= 10 vs < 10 and delivered-only orders) and maintain consistent official metric definitions.
Category Merchandising Lead  | Cares a lot   | Cannot change the work          | Keep Informed  | Review category-level compliance differences and coordinate promotion timing in slower-performing segments.


2. Questions & Playback

Closed vs. Open Questions

1. Original: "Do you want a bar chart or a line chart?"
   Open Question: "Which views best show how sub-10-minute compliance varies across clusters, hour bands, and categories, and how it moves day by day?"
   Why original was weak: It asked about chart type instead of the operational problem being investigated.

2. Original: "Should it be real-time?"
   Open Question: "How often do you need updated compliance figures to support your weekly operational review decisions?"
   Why original was weak: It assumed a live refresh need without checking how often decisions are actually made.

3. Original: "Do you need every late order listed?"
   Open Question: "Which clusters, hour bands, and categories have the lowest compliance and highest concentration of late deliveries?"
   Why original was weak: Listing every individual late order creates noise instead of pinpointing actionable problem segments.

Playback
The Regional Operations Director initially asked for a real-time dashboard listing every late order across all stores because her current weekly view is a single city-wide average across Mumbai and Bengaluru, leaving her to find out which cluster is struggling only when customers complain. What she actually needs is a clear breakdown by dark-store cluster, hour band, and category—along with daily trend context, confidence intervals, and clear SLA boundaries—so she can decide where to add riders or staff or hold back promotions instead of adding riders everywhere. I will build a 28-day diagnostic package containing a requirements document, SQLite database and SQL exports, spreadsheet statistics, a dashboard specification, and a one-page report.


3. Ask -> Need -> Build

Ask                                               | Need                                                                                 | Build
--------------------------------------------------+--------------------------------------------------------------------------------------+-----------------------------------------------------------------------------
Real-time dashboard of every late order across all stores | Identify which clusters and hour bands have the worst SLA compliance for weekly decisions | Ranked (cluster, hour_band) tables, worst-cell statistics, and a dashboard specification
Clearer view than a single city-wide weekly average | Track compliance over time and across categories without inventing unrecorded causes       | Daily compliance trend, category breakdown, and a concise report with clear limits
Avoid adding riders everywhere blindly             | Measure compliance gaps, boundary sensitivity, and uncertainty before acting           | 95% confidence intervals, empirical probabilities, and verb-led recommendations

Need Statement: Regional Operations Director needs to review sub-10-minute SLA compliance by dark-store cluster, hour band, and category weekly so that riders, staffing, and promotions are targeted to underperforming segments rather than spread across all stores.


4. KPI Definition: Sub-10-Minute Compliance

- **Starting point:** 79.01%
- **Boundary note:** Using the fixed `<= 10` rule on delivered orders gives an overall compliance of **79.01%**, whereas `< 10` gives **57.75**. Writing down and fixing the `<= 10` boundary rule upfront prevents ambiguity and ensures all downstream SQL, spreadsheet, and dashboard numbers match.
- Name: Sub-10-Minute Compliance
- Definition: Percentage of delivered orders completed in 10 minutes or less (delivery_minutes <= 10).
- Question answered: What share of completed (delivered) orders arrive within the 10-minute SLA overall and within each segment?
- Formula: SUM(within_sla) * 100.0 / COUNT(delivery_minutes) over status = 'Delivered' only, where within_sla = 1 when delivery_minutes <= 10 and 0 otherwise (Cancelled orders are excluded).
- Counted on: Delivered orders (status = 'Delivered'); cancelled orders have no delivery time and are excluded.
- Date used: order_date (2026-10-05 to 2026-11-01).
- Cut by: city, cluster, hour_band (Morning, Lunch, Afternoon, Evening), category, and order_date.
- Target: 80% (80.0%).
- Deadline: End of the next quarter.
- Starting point: 79.01% (overall compliance from Part B Task 3 under delivery_minutes <= 10).
- Owner: Regional Operations Director.
- Source: orders table in blinkit_sla.db (joined with dark_stores and hour_bands).

Boundary Note: Under the fixed rule delivery_minutes <= 10 on delivered orders, an order taking exactly 10 minutes counts as on time, giving an overall compliance of 79.01% in Part B Task 3. If evaluated strictly as delivery_minutes < 10, overall compliance drops to 57.75%—a 21.26 percentage-point difference—so writing down the <= 10 rule explicitly prevents silent metric changes.


5. Decision Log & Out of Scope

Decision Log
- 2026-11-24 — SLA rule (<= 10 minutes, delivered orders only): Fixed compliance at delivery_minutes <= 10 across Delivered orders only, excluding Cancelled orders. Agreed by: Regional Operations Director, Data & Analytics Lead. Why it matters: Keeps compliance consistent across SQL, spreadsheet checks, and the report while recording the 79.01% (<= 10) vs. 57.75% (< 10) boundary gap.

- 2026-11-24 — Static 28-day dataset for weekly review: Used the 28-day simulated dataset in blinkit_sla.db (2026-10-05 to 2026-11-01) for weekly operational review rather than building a live stream. Agreed by: Regional Operations Director, Rider-Fleet Operations Lead, Data & Analytics Lead. Why it matters: Matches the director's weekly review cadence and keeps scope focused on root-cause diagnosis.



Out of Scope
- Real-time / live streaming dashboard: Out of scope because decisions are made on a weekly review cadence and this project analyzes a fixed 28-day dataset.

- Inventing external root causes (such as traffic, weather, or rider strikes): Out of scope because external event logs are not in the data; where a cause is not shown by the data, it is recorded as cause unknown.

- Automated dispatch or live pricing changes: Out of scope because this engagement provides diagnostic findings and targeted operational recommendations rather than automated execution systems.
