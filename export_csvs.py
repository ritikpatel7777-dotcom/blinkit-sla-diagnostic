import csv
import sqlite3

conn = sqlite3.connect("blinkit_sla.db")
conn.row_factory = sqlite3.Row
cur = conn.cursor()


def dump_csv(filename, query):
    rows = cur.execute(query).fetchall()
    with open(filename, "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(rows[0].keys())
        for row in rows:
            writer.writerow([row[k] for k in rows[0].keys()])
    print(f"{filename}: {len(rows)} rows")


dump_csv(
    "cluster_band_cells.csv",
    """
    WITH cell_stats AS (
        SELECT d.city,
               d.cluster,
               h.band,
               d.cluster || ' - ' || h.band AS cell_label,
               COUNT(o.delivery_minutes) AS delivered_orders,
               SUM(o.within_sla) AS within_sla_orders,
               ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct,
               ROUND(AVG(o.delivery_minutes), 2) AS avg_minutes
        FROM orders o
        JOIN dark_stores d ON o.store_id = d.store_id
        JOIN hour_bands h ON STRFTIME('%H', o.order_ts) = h.hour_text
        WHERE o.status = 'Delivered'
        GROUP BY d.city, d.cluster, h.band
        HAVING COUNT(o.delivery_minutes) >= 150
    )
    SELECT city,
           cluster,
           band,
           cell_label,
           delivered_orders,
           within_sla_orders,
           compliance_pct,
           avg_minutes,
           RANK() OVER (ORDER BY compliance_pct ASC) AS rank_overall
    FROM cell_stats
    ORDER BY rank_overall ASC, cell_label ASC;
    """,
)

dump_csv(
    "daily_compliance.csv",
    """
    SELECT order_date,
           COUNT(delivery_minutes) AS delivered_orders,
           ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY order_date
    ORDER BY order_date ASC;
    """,
)

dump_csv(
    "category_compliance.csv",
    """
    SELECT category,
           COUNT(delivery_minutes) AS delivered_orders,
           ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY category
    ORDER BY compliance_pct ASC, category ASC;
    """,
)

dump_csv(
    "kpi_summary.csv",
    """
    SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS overall_compliance_pct,
           ROUND((
               SELECT SUM(within_sla) * 100.0 / COUNT(delivery_minutes)
               FROM orders
               WHERE status = 'Delivered'
                 AND order_date BETWEEN '2026-10-05' AND '2026-10-11'
           ), 2) AS first_7_days_pct,
           ROUND((
               SELECT SUM(within_sla) * 100.0 / COUNT(delivery_minutes)
               FROM orders
               WHERE status = 'Delivered'
                 AND order_date BETWEEN '2026-10-26' AND '2026-11-01'
           ), 2) AS last_7_days_pct
    FROM orders
    WHERE status = 'Delivered';
    """,
)

dump_csv(
    "focus_delivery_minutes.csv",
    """
    SELECT o.order_id,
           d.city,
           d.cluster,
           h.band,
           o.delivery_minutes
    FROM orders o
    JOIN dark_stores d ON o.store_id = d.store_id
    JOIN hour_bands h ON STRFTIME('%H', o.order_ts) = h.hour_text
    WHERE o.status = 'Delivered'
      AND (
          (d.cluster = 'Whitefield' AND h.band = 'Lunch')
          OR (d.cluster = 'Andheri' AND h.band = 'Evening')
          OR (d.cluster = 'Thane' AND h.band = 'Morning')
      )
    ORDER BY d.cluster ASC, h.band ASC, o.order_id ASC;
    """,
)

conn.close()