# KPI Definitions | Working Reference

Use these definitions only after confirming the exact columns and business rules in the supplied data.

| KPI | Suggested definition | Validation requirement |
|---|---|---|
| Total Orders | Count of distinct valid Order IDs | Confirm order grain and exclude/retain cancelled orders by business rule |
| Total Shipments | Count of shipment records or distinct shipment IDs | State which grain is used |
| On-Time Delivery % | On-time delivered shipments ÷ eligible delivered shipments × 100 | Confirm on-time flag / threshold and denominator |
| Total Freight Cost | Sum of freight cost at shipment grain | Currency is unspecified in source data |
| Freight Cost per KM | Total freight cost ÷ total distance | Use weighted ratio, not average of row ratios, unless explicitly intended |
| Complaint Count | Count of complaint records | Confirm complaint ID uniqueness |
| Average Resolution Days | Average of valid resolution duration values | Exclude unresolved or invalid durations according to stated rule |
| Below Reorder Point | Count of inventory records where stock on hand is below reorder point | Confirm inventory record grain |
| At/Below Safety Stock | Count of inventory records where stock on hand is at or below safety stock | Confirm inventory record grain |

Do not present a net-profit KPI unless all required cost components and the calculation rule are available.
