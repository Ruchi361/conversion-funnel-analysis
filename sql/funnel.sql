-- name: total_funnel
SELECT
    SUM(page_views) AS page_views,
    SUM(add_to_cart) AS add_to_cart,
    SUM(checkout) AS checkout,
    SUM(orders) AS orders,
    ROUND(100.0 * SUM(orders) / SUM(page_views), 2) AS conversion_pct
FROM page_data;

-- name: by_device
SELECT
    device,
    SUM(page_views) AS page_views,
    ROUND(100.0 * SUM(add_to_cart) / SUM(page_views), 1) AS view_to_cart,
    ROUND(100.0 * SUM(checkout) / SUM(add_to_cart), 1) AS cart_to_checkout,
    ROUND(100.0 * SUM(orders) / SUM(checkout), 1) AS checkout_to_order,
    ROUND(100.0 * SUM(orders) / SUM(page_views), 2) AS conversion_pct
FROM page_data
GROUP BY device
ORDER BY conversion_pct DESC;

-- name: product_change
-- View to cart rate in May (4 weeks) and June (4 weeks)
SELECT
    product,
    device,
    ROUND(100.0 * SUM(CASE WHEN date < '2025-06-02' THEN add_to_cart END) / SUM(CASE WHEN date < '2025-06-02' THEN page_views END), 1) AS may,
    ROUND(100.0 * SUM(CASE WHEN date >= '2025-06-02' THEN add_to_cart END) / SUM(CASE WHEN date >= '2025-06-02' THEN page_views END), 1) AS june,
    june - may AS change
FROM page_data
GROUP BY product, device
ORDER BY change;

-- name: weekly_protein_bar
SELECT
    DATE_TRUNC('week', date)::DATE AS week,
    device,
    100.0 * SUM(add_to_cart) / SUM(page_views) AS view_to_cart
FROM page_data
WHERE product = 'Protein Bar'
GROUP BY 1, 2
ORDER BY 1, 2;
