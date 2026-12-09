# Blinkit Delivery SLA Diagnostic — AI-Assisted Workflow Log

## 1. Structured Prompt Used (Task, Context, Constraints, Format)

- **Task:** Draft the executive narrative prose for the Blinkit sub-10-minute delivery SLA one-page report from the pre-verified numbers table below (do not perform any arithmetic or recomputation).
- **Context:** Blinkit's Regional Operations Director reviews weekly compliance across Mumbai and Bengaluru clusters and hour bands ahead of the next-quarter SLA target deadline. The dataset is simulated order data in `blinkit_sla.db` (`2026-10-05` to `2026-11-01`; 6,000 total orders, 5,616 delivered orders, 384 cancelled orders excluded). Verified figures: overall compliance `79.01%` (`<= 10` minutes, delivered orders only; target `80%`; `< 10` minutes would be `57.75%`); first 7 days `80.97%` (`2026-10-05` to `2026-10-11`); last 7 days `76.14%` (`2026-10-26` to `2026-11-01`); worst cluster-band cells below `60%` are  `Whitefield - Lunch` (`42.63%`, `n = 251`, mean `11.07` min, median `11` min, `SD` `1.82` min) and `Andheri - Evening` (`48.49%`, `n = 332`, mean `11.95` min, median `11` min, `SD` `3.71` min), followed by `Koramangala - Evening` (`59.54%`); `8` of `24` cells fall below `80%`; `Thane - Morning` is `93.40%` (`n = 197`, median `8` min, `SD` `1.78` min); category compliance is `Fruits & Vegetables` (`62.4%`), `Snacks & Beverages` (`83.56%`), `Dairy & Bread` (`84.74%`), and two other categories at `81.63%` and `84.57%`; daily delivered volume averages roughly `200` orders per day.
- **Constraints:** Stay at or below `350` words total. Use only the verified numbers provided above—never invent causes (write `"cause unknown"` wherever a cause is not in the data). Name the comparison benchmark for every comparison. State that single-day figures are noisy (~200 delivered orders per day). Avoid hype or buzzwords. Make every recommendation start with an action verb (`Cap`, `Stop`, `Start`, `Move`, or `Review`) and tie it to a specific cell, cluster, or category.
- **Format:** Markdown with these exact labelled sections: `Headline`, `Audience and timeline`, `Data source and period`, `Decision required`, `What we found`, `Evidence` (plain-text repo file paths only, no links), `Recommendation`, `Next steps` (each with owner role and due date), and `Limitations`.

---

## 2. First-Draft Problems and Prompt Fixes

### Problem 1: Invented operational causes in the first draft
- **What went wrong:** The first draft claimed that `Andheri - Evening` dropped because of rain and evening traffic, and that `Fruits & Vegetables` slowed down because of extra produce weighing. Those explanations do not exist in the simulated table.
- **Prompt fix:** Added an explicit rule in **Constraints** stating: *"Use only the verified numbers provided above—never invent causes (write `"cause unknown"` wherever a cause is not in the data)."*

### Problem 2: Vague comparisons and missing benchmarks
- **What went wrong:** The first draft said compliance "dropped noticeably" and that `Fruits & Vegetables` was "much lower than other items" without naming the exact comparison figures or benchmark (`80%` target, `80.97%` first-7-days baseline, and `81.63%–84.74%` peer categories).
- **Prompt fix:** Added *"Name the comparison benchmark for every comparison"* to **Constraints** and supplied the exact baseline and peer values in **Context**.

### Problem 3: Non-actionable and generic recommendations
- **What went wrong:** The first draft suggested "improving operations across the network" instead of starting with a clear action verb and tying each action to a specific bottleneck cell or category.
- **Prompt fix:** Tightened **Constraints** to require each recommendation to start with a verb (`Cap`, `Stop`, `Start`, `Move`, or `Review`) and name a specific cell, cluster, or category.

---

## 3. Validation Note

- **Title:** Blinkit Delivery SLA Diagnostic — AI-Assisted Report Drafting Log
- **Sources:** Simulated Blinkit order dataset (`blinkit_sla.db`: `orders`, `dark_stores`, `hour_bands` from `2026-10-05` to `2026-11-01`), Part B SQL outputs and CSV exports (`kpi_summary.csv`, `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `focus_delivery_minutes.csv`), Part C spreadsheet statistics (`blinkit_sla_stats.xlsx`), and Part D dashboard specification (`docs/dashboard_spec.md`).
- **AI usage:** Used an AI chat assistant solely to draft and format narrative text for `docs/one_page_report.md` from already-verified figures pasted into the prompt; no metrics, averages, percentages, or counts were computed by AI.
- **Manual checks actually performed:** Verified every percentage, count, sample size (`n`), median, mean, and standard deviation against Part B SQL/CSV outputs and Part C `Cell Stats` / `Pivot Table 1` reconciliation (`Matches Part B?` = `Yes`); confirmed exact section labels (`Headline`, `Audience and timeline`, `Data source and period`, `Decision required`, `What we found`, `Evidence`, `Recommendation`, `Next steps`, `Limitations`); checked that `"cause unknown"` appears where causes are absent; verified daily-noise wording (~200 delivered orders/day); and confirmed the report word count is within `350` words.
- **Changes made:** Removed invented traffic/weather/produce-weighing explanations and replaced them with `"cause unknown"`; added explicit benchmarks (`80%` target, `80.97%` first 7 days, `76.14%` last 7 days, `81.63%–84.74%` other categories); converted generic suggestions into verb-led recommendations tied to `Whitefield - Lunch`, `Andheri - Evening`, `Koramangala - Evening`, and `Fruits & Vegetables`; and trimmed prose to stay well under `350` words.
- **Analysis limits:** The dataset is a 28-day simulated snapshot (`2026-10-05` to `2026-11-01`) with no external operational logs (weather, traffic, rider shifts, or store staffing), so underlying causes outside delivery-time distributions remain `"cause unknown"`; single-day compliance fluctuates because daily volume is around `200` delivered orders; and compliance depends on the `<= 10` minute policy (`79.01%`) versus `< 10` minutes (`57.75%`).
