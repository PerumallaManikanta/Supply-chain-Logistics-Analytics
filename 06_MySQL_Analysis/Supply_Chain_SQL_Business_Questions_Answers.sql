-- Supply Chain & Logistics Analytics
-- MySQL 8.0 | Business Questions and SQL Answers
-- Source tables: orders, shipments, products, suppliers, warehouses,
--                carriers, inventory, customer_complaints
-- Important: use LEFT JOIN where dimensions may have unmatched IDs.
-- Run each numbered query independently.

-- Q01. How many orders, customers, products and warehouses are represented?
SELECT
    COUNT(*) AS total_order_rows,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT product_id) AS product_ids_in_orders,
    COUNT(DISTINCT warehouse_id) AS warehouses_used
FROM orders;

-- Q02. What is the order count and share by order status?
SELECT
    order_status,
    COUNT(*) AS order_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 2) AS order_share_pct
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- Q03. What are monthly order volumes and status counts?
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders,
    SUM(order_status = 'Delivered') AS delivered_orders,
    SUM(order_status = 'Cancelled') AS cancelled_orders,
    SUM(order_status = 'Returned') AS returned_orders
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;

-- Q04. Which warehouses process the most orders?
SELECT
    w.warehouse_id,
    w.warehouse_name,
    w.city,
    COUNT(o.order_id) AS total_orders
FROM warehouses AS w
LEFT JOIN orders AS o ON o.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name, w.city
ORDER BY total_orders DESC;

-- Q05. Which product categories have the highest order volume?
-- LEFT JOIN retains order records even when product IDs are unmatched.
SELECT
    COALESCE(p.category, 'Unmatched product ID') AS product_category,
    COUNT(*) AS order_lines,
    SUM(o.quantity) AS units_ordered
FROM orders AS o
LEFT JOIN products AS p ON p.product_id = o.product_id
GROUP BY COALESCE(p.category, 'Unmatched product ID')
ORDER BY order_lines DESC;

-- Q06. What is the estimated gross order value by category?
-- This is an estimate based on current product unit_price, quantity and discount.
-- It is not accounting revenue; unmatched product IDs are excluded from priced value.
SELECT
    COALESCE(p.category, 'Unmatched product ID') AS product_category,
    ROUND(SUM(
        CASE WHEN p.unit_price IS NOT NULL
             THEN o.quantity * p.unit_price *
                  (1 - CASE WHEN o.discount > 1 THEN o.discount / 100 ELSE o.discount END)
             ELSE 0 END
    ), 2) AS estimated_order_value,
    SUM(p.unit_price IS NULL) AS order_rows_without_product_price
FROM orders AS o
LEFT JOIN products AS p ON p.product_id = o.product_id
GROUP BY COALESCE(p.category, 'Unmatched product ID')
ORDER BY estimated_order_value DESC;

-- Q07. What is total freight spend and average freight cost per shipment?
SELECT
    COUNT(*) AS shipment_count,
    ROUND(SUM(freight_cost), 2) AS total_freight_cost,
    ROUND(AVG(freight_cost), 2) AS avg_freight_per_shipment,
    ROUND(SUM(freight_cost) / NULLIF(SUM(distance_km), 0), 2) AS weighted_freight_cost_per_km
FROM shipments;

-- Q08. What is the shipment-status distribution?
SELECT
    shipment_status,
    COUNT(*) AS shipment_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM shipments), 2) AS shipment_share_pct
FROM shipments
GROUP BY shipment_status
ORDER BY shipment_count DESC;

-- Q09. Which carriers handle the most shipments?
SELECT
    c.carrier_id,
    c.carrier_name,
    c.transport_mode,
    COUNT(s.shipment_id) AS shipment_count
FROM carriers AS c
LEFT JOIN shipments AS s ON s.carrier_id = c.carrier_id
GROUP BY c.carrier_id, c.carrier_name, c.transport_mode
ORDER BY shipment_count DESC;

-- Q10. Which carriers have the highest observed delay rate?
SELECT
    c.carrier_name,
    COUNT(s.shipment_id) AS shipment_count,
    SUM(s.shipment_status = 'Delayed') AS delayed_shipments,
    ROUND(100.0 * SUM(s.shipment_status = 'Delayed') /
          NULLIF(COUNT(s.shipment_id), 0), 2) AS delayed_rate_pct,
    ROUND(AVG(s.delay_days), 2) AS avg_delay_days
FROM carriers AS c
JOIN shipments AS s ON s.carrier_id = c.carrier_id
GROUP BY c.carrier_id, c.carrier_name
HAVING COUNT(s.shipment_id) > 0
ORDER BY delayed_rate_pct DESC;

-- Q11. Which routes have the highest freight cost per kilometre?
SELECT
    CONCAT(origin_city, ' -> ', destination_city) AS route,
    COUNT(*) AS shipment_count,
    ROUND(SUM(freight_cost), 2) AS freight_spend,
    SUM(distance_km) AS total_distance_km,
    ROUND(SUM(freight_cost) / NULLIF(SUM(distance_km), 0), 2) AS freight_cost_per_km
FROM shipments
GROUP BY origin_city, destination_city
HAVING COUNT(*) >= 10 AND SUM(distance_km) > 0
ORDER BY freight_cost_per_km DESC;

-- Q12. How many complaints are recorded by category and severity?
SELECT
    complaint_category,
    severity,
    COUNT(*) AS complaint_count
FROM customer_complaints
GROUP BY complaint_category, severity
ORDER BY complaint_count DESC;

-- Q13. What is the average complaint resolution time by category?
SELECT
    complaint_category,
    COUNT(*) AS complaint_count,
    ROUND(AVG(resolution_days), 2) AS avg_resolution_days,
    SUM(status IN ('Open', 'In Progress')) AS unresolved_complaints
FROM customer_complaints
GROUP BY complaint_category
ORDER BY avg_resolution_days DESC;

-- Q14. What percentage of orders have at least one customer complaint?
SELECT
    COUNT(DISTINCT cc.order_id) AS orders_with_complaints,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    ROUND(100.0 * COUNT(DISTINCT cc.order_id) /
          NULLIF((SELECT COUNT(*) FROM orders), 0), 2) AS order_complaint_rate_pct
FROM customer_complaints AS cc;

-- Q15. Which warehouses have the highest inventory below reorder point?
SELECT
    w.warehouse_id,
    w.warehouse_name,
    COUNT(*) AS inventory_records,
    SUM(i.stock_on_hand < i.reorder_point) AS below_reorder_records,
    ROUND(100.0 * SUM(i.stock_on_hand < i.reorder_point) / COUNT(*), 2) AS below_reorder_pct
FROM inventory AS i
JOIN warehouses AS w ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name
ORDER BY below_reorder_pct DESC;

-- Q16. Which products are at or below safety stock?
SELECT
    i.inventory_id,
    i.warehouse_id,
    i.product_id,
    p.product_name,
    i.stock_on_hand,
    i.safety_stock,
    i.reorder_point,
    i.abc_class
FROM inventory AS i
LEFT JOIN products AS p ON p.product_id = i.product_id
WHERE i.stock_on_hand <= i.safety_stock
ORDER BY (i.safety_stock - i.stock_on_hand) DESC;

-- Q17. What is the supplier rating and lead-time profile?
SELECT
    status,
    COUNT(*) AS supplier_count,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM suppliers
GROUP BY status
ORDER BY supplier_count DESC;

-- Q18. Which suppliers have the longest lead times?
SELECT
    supplier_id,
    supplier_name,
    state,
    category,
    rating,
    lead_time_days,
    status
FROM suppliers
ORDER BY lead_time_days DESC, rating ASC
LIMIT 10;

-- Q19. What is the inventory value by ABC class?
-- Uses product unit_price as a proxy; not a verified accounting inventory valuation.
SELECT
    i.abc_class,
    SUM(i.stock_on_hand) AS units_on_hand,
    ROUND(SUM(i.stock_on_hand * p.unit_price), 2) AS estimated_inventory_value,
    COUNT(*) AS inventory_records
FROM inventory AS i
LEFT JOIN products AS p ON p.product_id = i.product_id
GROUP BY i.abc_class
ORDER BY estimated_inventory_value DESC;

-- Q20. Which supplier categories have the most suppliers?
SELECT
    category,
    COUNT(*) AS supplier_count,
    ROUND(AVG(rating), 2) AS avg_supplier_rating,
    ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM suppliers
GROUP BY category
ORDER BY supplier_count DESC;

-- Q21. What is the monthly freight spend and shipment volume?
SELECT
    DATE_FORMAT(ship_date, '%Y-%m') AS ship_month,
    COUNT(*) AS shipment_count,
    ROUND(SUM(freight_cost), 2) AS freight_spend,
    ROUND(SUM(freight_cost) / NULLIF(SUM(distance_km), 0), 2) AS freight_cost_per_km
FROM shipments
GROUP BY DATE_FORMAT(ship_date, '%Y-%m')
ORDER BY ship_month;

-- Q22. How many shipment records have no matching order?
SELECT
    COUNT(*) AS unmatched_shipment_rows,
    COUNT(DISTINCT s.order_id) AS unmatched_order_ids
FROM shipments AS s
LEFT JOIN orders AS o ON o.order_id = s.order_id
WHERE o.order_id IS NULL;

-- Q23. How many order records have no matching product?
SELECT
    COUNT(*) AS order_rows_without_product_match,
    COUNT(DISTINCT o.product_id) AS unmatched_product_ids
FROM orders AS o
LEFT JOIN products AS p ON p.product_id = o.product_id
WHERE p.product_id IS NULL;

-- Q24. Which shipment records have a delivery date earlier than ship date?
SELECT
    shipment_id,
    order_id,
    ship_date,
    delivery_date,
    DATEDIFF(delivery_date, ship_date) AS date_difference_days
FROM shipments
WHERE delivery_date IS NOT NULL
  AND ship_date IS NOT NULL
  AND delivery_date < ship_date
ORDER BY ship_date;

-- Q25. What is the carrier-level freight cost per kilometre and damage/loss rate?
SELECT
    c.carrier_name,
    COUNT(s.shipment_id) AS shipment_count,
    ROUND(SUM(s.freight_cost) / NULLIF(SUM(s.distance_km), 0), 2) AS freight_cost_per_km,
    ROUND(100.0 * SUM(s.shipment_status IN ('Damaged', 'Lost')) /
          NULLIF(COUNT(s.shipment_id), 0), 2) AS damaged_or_lost_rate_pct
FROM carriers AS c
JOIN shipments AS s ON s.carrier_id = c.carrier_id
GROUP BY c.carrier_id, c.carrier_name
ORDER BY damaged_or_lost_rate_pct DESC;

-- Q26. What is the relationship between warehouse order volume and complaints?
SELECT
    w.warehouse_id,
    w.warehouse_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT cc.complaint_id) AS complaint_count,
    ROUND(100.0 * COUNT(DISTINCT cc.complaint_id) /
          NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS complaints_per_100_orders
FROM warehouses AS w
LEFT JOIN orders AS o ON o.warehouse_id = w.warehouse_id
LEFT JOIN customer_complaints AS cc ON cc.order_id = o.order_id
GROUP BY w.warehouse_id, w.warehouse_name
ORDER BY complaints_per_100_orders DESC;

-- Q27. Which products have the highest inventory across warehouses?
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(i.stock_on_hand) AS total_stock_on_hand,
    SUM(i.reorder_point) AS combined_reorder_point
FROM products AS p
JOIN inventory AS i ON i.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_stock_on_hand DESC
LIMIT 15;

-- Q28. What are the overall data-quality counts for key relationships?
SELECT 'Orders -> Products' AS relationship_name, COUNT(*) AS unmatched_rows
FROM orders o LEFT JOIN products p ON p.product_id = o.product_id
WHERE p.product_id IS NULL
UNION ALL
SELECT 'Shipments -> Orders', COUNT(*)
FROM shipments s LEFT JOIN orders o ON o.order_id = s.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'Products -> Suppliers', COUNT(*)
FROM products p LEFT JOIN suppliers su ON su.supplier_id = p.supplier_id
WHERE su.supplier_id IS NULL;
