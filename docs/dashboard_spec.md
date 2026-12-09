# Blinkit Delivery SLA Diagnostic — Dashboard Specification

## 1. Worksheets (`W1`–`W5`)

### W1 Daily Trend
- **Data source:** `daily_compliance.csv`
- **Columns shelf:** `order_date` (continuous or discrete day axis in ascending chronological order from `2026-10-05` to `2026-11-01`)
- **Rows shelf:** `compliance_pct` (continuous measure)
- **Marks card:** Line mark type; single uniform line colour; mark labels hidden on all daily points except where needed by annotations
- **Filter / Sort:** Ordered chronologically by `order_date` (`2026-10-05` to `2026-11-01`); no city filter applied
- **Annotations:**
  - **Point annotation** on lowest day (`2026-10-31`, `72.86%`): `"Lowest day: 72.86% on 2026-10-31"`
  - **Area annotation** over last 7 days (`2026-10-26` to `2026-11-01`): `"Last 7 days (2026-10-26 to 2026-11-01): 76.14% compliance (vs. 80.97% in first 7 days)"`
- **Values displayed:**
  - First day (`2026-10-05`): `76.5`
  - Last day (`2026-11-01`): `73.91`
  - Lowest day: `72.86` (on `2026-10-31`)

### W2 Cluster-Band Cells
- **Data source:** `cluster_band_cells.csv`
- **Columns shelf:** `compliance_pct` (continuous measure)
- **Rows shelf:** `cell_label` (discrete dimension)
- **Marks card:** Bar mark type; colour encoded so the three bottleneck cells (`Whitefield - Lunch`, `Andheri - Evening`, `Koramangala - Evening`) use one highlight colour and every other cell uses grey; mark labels shown on bars
- **Filter / Sort:** Sorted by `compliance_pct` ascending (lowest compliance at the top/left); dashboard `city` filter applied to `W2` only
- **Annotations:** None required beyond bottleneck highlight encoding and mark labels
- **Values displayed (three highlighted bottleneck cells):**
  - `Whitefield - Lunch`: `42.63`
  - `Andheri - Evening`: `48.49`
  - `Koramangala - Evening`: `59.54`

### W3 Worst N
- **Data source:** `cluster_band_cells.csv` (same data source as `W2`)
- **Parameter:** Integer parameter named `Worst N` with current value `3` and allowed range `3` to `7` (step `1`)
- **Columns shelf:** `compliance_pct` (continuous measure)
- **Rows shelf:** `cell_label` (discrete dimension)
- **Marks card:** Bar mark type; highlight colour for bottleneck/selected cells and grey for remaining bars in view; mark labels shown
- **Filter / Sort:** Top-and-Bottom filter on `cell_label` set to **Bottom** `Worst N` by `compliance_pct` ascending; excluded from the dashboard `city` filter; receives click-to-filter action from `W2`
- **Annotations:** Parameter control for `Worst N` (`3` to `7`, default `3`) and action filter indicator
- **Values displayed:**
  - At `N = 3`: `Whitefield - Lunch` (`42.63`), `Andheri - Evening` (`48.49`), `Koramangala - Evening` (`59.54`)
  - At `N = 5`: `Whitefield - Lunch` (`42.63`), `Andheri - Evening` (`48.49`), `Koramangala - Evening` (`59.54`), plus the next two lowest cells in `cluster_band_cells.csv` (`Powai - Evening` `74.26` and `Powai - Lunch` `77.87`)
  - After clicking the `Whitefield - Lunch` bar in `W2`: shows that one cell (`Whitefield - Lunch`: `42.63`)

### W4 Category
- **Data source:** `category_compliance.csv`
- **Columns shelf:** `compliance_pct` (continuous measure)
- **Rows shelf:** `category` (discrete dimension)
- **Marks card:** Bar mark type; `Fruits & Vegetables` in a highlight colour and the other four categories in grey; mark labels shown
- **Filter / Sort:** Sorted by `compliance_pct` ascending; no city filter applied
- **Annotations:** None required beyond highlight colour and mark labels
- **Values displayed (all five categories):**
  - `Fruits & Vegetables`: `62.4`
  - `Household`: `81.63`
  - `Snacks & Beverages`: `83.56`
  - `Personal Care`: `84.57`
  - `Dairy & Bread`: `84.74`

### W5 Big Numbers
- **Data source:** `kpi_summary.csv`
- **Columns shelf:** Measure Names / individual KPI text columns (`overall_compliance_pct`, `first_7_days_pct`, `last_7_days_pct`)
- **Rows shelf:** Measure Values / KPI text labels
- **Marks card:** Text mark type with enlarged font size displaying each KPI label and value cleanly
- **Filter / Sort:** No filters applied (`kpi_summary.csv` has one summary row)
- **Annotations:** None required
- **Values displayed:**
  - Overall compliance (`overall_compliance_pct`): `79.01`
  - First-7-days compliance (`first_7_days_pct`): `80.97`
  - Last-7-days compliance (`last_7_days_pct`): `76.14`

---

## 2. Dashboard Assembly and Interactivity

- **Dashboard size:** Fixed size `1200 x 768` pixels
- **Title text box:** Top banner title: `"Blinkit Delivery SLA Diagnostic — Sub-10-Minute Compliance (2026-10-05 to 2026-11-01)"`
- **Worksheet arrangement order:** Top KPI strip (`W5 Big Numbers`), followed by middle comparison row (`W2 Cluster-Band Cells` on the left, `W3 Worst N` on the right), and bottom diagnostic row (`W1 Daily Trend` on the left, `W4 Category` on the right)
- **City filter reach (`W2` only):**
  - The `city` filter is shown on the dashboard and applied **only to `W2 Cluster-Band Cells`**.
  - **Why `W3` is excluded from the `city` filter:** `W3` uses the same data source (`cluster_band_cells.csv`), but must be left out of the `city` filter's reach because filtering a lowest-`N` view by city would show fewer than `N` bars instead of that city's own lowest `N` cells.
  - **Why `W1`, `W4`, and `W5` cannot be reached by the `city` filter:** `W1` (`daily_compliance.csv`), `W4` (`category_compliance.csv`), and `W5` (`kpi_summary.csv`) do not contain a `city` column in their respective CSV exports (and `W5` / `W1` report city-wide/overall figures).
- **Click-to-filter setting (`W2 -> W3`):** Configure a Dashboard Filter Action where **Source Sheet** = `W2 Cluster-Band Cells`, **Target Sheet** = `W3 Worst N`, **Run action on** = `Select` (click), and **Clearing the selection will** = `Show all values` (returning `W3` to the `Worst N` parameter filter). When the user clicks the `Whitefield - Lunch` bar in `W2`, `W3` filters to `Whitefield - Lunch` (`42.63`).

---

## 3. Five-Point Story

1. **Caption:** Overall compliance stands at `79.01%` across delivered orders, just below the `80%` target, and has slipped from `80.97%` in the first seven days to `76.14%` in the last seven days.
   - **View shown:** `W5 Big Numbers`
   - **Annotation:** None

2. **Caption:** Daily compliance opened at `76.5%` on `2026-10-05`, fell to its lowest point of `72.86%` on `2026-10-31`, and ended at `73.91%` on `2026-11-01`.
   - **View shown:** `W1 Daily Trend`
   - **Annotation:** Point annotation `"Lowest day: 72.86% on 2026-10-31"` and area annotation `"Last 7 days (2026-10-26 to 2026-11-01): 76.14% compliance (vs. 80.97% in first 7 days)"`

3. **Caption:** Only `3` of the `24` cluster-band cells are below `60%` compliance—`Whitefield - Lunch` (`42.63%`), `Andheri - Evening` (`48.49%`), and `Koramangala - Evening` (`59.54%`)—while `8` cells fall below `80%`.
   - **View shown:** `W2 Cluster-Band Cells`
   - **Annotation:** Highlighting the three bottleneck cells (`42.63`, `48.49`, `59.54`) against grey peer cells

4. **Caption:** Setting `Worst N = 3` isolates the three lowest cells (`42.63%`, `48.49%`, `59.54%`), while expanding to `N = 5` brings in the next two lowest cells (`74.26%` and `77.87%`) and clicking `Whitefield - Lunch` isolates its `42.63%` compliance.
   - **View shown:** `W3 Worst N`
   - **Annotation:** Parameter control `Worst N` set to `3` (range `3–7`) and active selection on `Whitefield - Lunch` (`42.63`)

5. **Caption:** By product category, `Fruits & Vegetables` lags at `62.4%` compliance compared with `81.63%`, `83.56%`, `84.57%`, and `84.74%` across the other four categories.
   - **View shown:** `W4 Category`
   - **Annotation:** Highlighting `Fruits & Vegetables` (`62.4`) against the other four categories
