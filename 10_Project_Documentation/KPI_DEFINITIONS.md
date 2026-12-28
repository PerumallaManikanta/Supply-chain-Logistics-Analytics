# KPI Definitions | Working Reference

[Project home](../README.md) · [Documentation index](README.md) · [Data dictionary](DATA_DICTIONARY.md)

Use these as candidate definitions only. Confirm column names, data grain, filters and business rules in the source files and target database before publishing results.

| KPI | Working definition | Validation requirement |
|---|---|---|
| Total Orders | Count of distinct valid Order IDs | Confirm key uniqueness and treatment of cancelled, returned or unknown statuses |
| Total Shipments | Count of shipment records or distinct shipment IDs | State which grain is used |
| On-Time Delivery % | Eligible on-time delivered shipments divided by eligible delivered shipments, multiplied by 100 | Confirm the on-time rule and denominator |
| Total Freight | Sum of freight at shipment grain | Currency is unspecified; do not attach a currency symbol |
| Freight per Distance | Total freight divided by total distance | Use a weighted ratio unless a row-level average is explicitly intended |
| Complaint Count | Count of complaint records | Confirm complaint ID uniqueness |
| Average Resolution Days | Average of valid resolution durations | Define treatment of unresolved or invalid durations |
| Below Reorder Point | Count of inventory records where stock on hand is below reorder point | Confirm inventory grain and field names |
| At/Below Safety Stock | Count of inventory records where stock on hand is at or below safety stock | Confirm inventory grain and field names |

Do not present sales less freight as net profit. The supplied data does not establish all cost components required for a net-profit calculation.
