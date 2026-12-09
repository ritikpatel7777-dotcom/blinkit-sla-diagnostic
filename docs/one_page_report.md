# Blinkit Delivery SLA Diagnostic — One-Page Report

**Headline:** Sub-10-minute SLA compliance stands at 79.01% across delivered orders—below the 80% target—and dropped from 80.97% in the first seven days to 76.14% in the last seven days, driven sharply by Whitefield - Lunch (42.63%), Andheri - Evening (48.49%), Koramangala - Evening (59.54%), and Fruits & Vegetables (62.4%).

**Audience and timeline:** Prepared for the Regional Operations Director and regional operations review for the weekly operating review ahead of the next-quarter SLA target deadline.

**Data source and period:** Simulated Blinkit order records in `blinkit_sla.db` (`orders`, `dark_stores`, and `hour_bands`) covering 28 days from `2026-10-05` to `2026-11-01` (6,000 total orders; 5,616 delivered orders; 384 cancelled orders excluded from delivery compliance).

**Decision required:** The Regional Operations Director must decide where to allocate rider and store-staff capacity across clusters and hour bands, whether to hold back new-customer promotions in lagging segments, and how to address `Fruits & Vegetables` turnaround—rather than adding riders uniformly across all stores.

**What we found:**
- Overall compliance is 79.01% (below the 80% target) and slipped by 4.83 percentage points from 80.97% (first 7 days) to 76.14% (last 7 days); cause unknown from this dataset alone.
- Only 3 of 24 cluster-band cells fall below 60%—`Whitefield - Lunch` (42.63%, 95% CI around mean ~11.07 min, `n = 251`), `Andheri - Evening` (48.49%, `n = 332`), and `Koramangala - Evening` (59.54%)—while 8 cells fall below 80%; cause unknown.
- `Fruits & Vegetables` is at 62.4% compliance compared with 81.63% to 84.74% across the other four categories; not recorded in this dataset.

**Evidence:**
`docs/requirements.md`, `02_aggregation_joins.sql`, `03_segments.sql`, `04_trend.sql`, `kpi_summary.csv`, `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `focus_delivery_minutes.csv`, `blinkit_sla_stats.xlsx`, and `docs/dashboard_spec.md`.

**Recommendation:**
- **Cap** or pause new-customer promotions in `Whitefield - Lunch` (42.63%), `Andheri - Evening` (48.49%), and `Koramangala - Evening` (59.54%) until compliance recovers toward the 80% benchmark.
- **Move** flex rider and picking shifts toward `Whitefield - Lunch`, `Andheri - Evening`, and `Koramangala - Evening` instead of uniform city-wide rider additions.
- **Audit** `Fruits & Vegetables` (62.4%) prep, picking, and dispatch workflows against higher-compliance categories (81.63%–84.74%) to identify bottlenecks.

**Next steps:**
- Approve targeted shift and promotion holds for `Whitefield - Lunch`, `Andheri - Evening`, and `Koramangala - Evening` — Owner: Regional Operations Director; Due: next weekly operations review.
- Audit `Fruits & Vegetables` store-level picking and handoff times — Owner: Category & Dark-Store Operations Leads; Due: within 7 days of review.
- Track weekly cluster-band compliance against the 80% target — Owner: Analytics / Operations Reporting Lead; Due: weekly through end of next quarter.

**Limitations:**
- Single-day figures are noisy because daily volume averages about 200 delivered orders per day, making daily dips harder to act on than weekly or cell-level patterns.
- Simulated data contains no rider counts, weather, traffic, or store-staff logs, so operational root causes outside delivery-time distributions remain cause unknown; exact-10-minute orders (where `<= 10` gives 79.01% vs. `< 10` giving 57.75%) are sensitive to boundary policy.
