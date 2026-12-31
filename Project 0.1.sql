-- ============================================================================
-- Mini Project SQL: TheLook E-commerce
-- Dataset: bigquery-public-data.thelook_ecommerce
-- Role: Junior Data Analyst
-- ============================================================================

-- 1. Analisis Produk
-- Tujuan: Mengetahui karakteristik 20 produk pertama yang dijual.
-- Materi: SELECT, FROM, LIMIT
SELECT
    name AS product_name,
    category,
    department,
    brand,
    retail_price
FROM
    `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;


-- 2. Identifikasi Produk Premium
-- Tujuan: Mencari produk dengan harga retail di atas 100 untuk kampanye premium.
-- Materi: WHERE, ORDER BY, DESC
SELECT
    name AS product_name,
    category,
    brand,
    retail_price
FROM
    `bigquery-public-data.thelook_ecommerce.products`
WHERE
    retail_price > 100
ORDER BY
    retail_price DESC;


-- 3. Evaluasi Kategori Produk
-- Tujuan: Mengetahui kategori dengan jumlah produk terbanyak.
-- Materi: COUNT, GROUP BY, ORDER BY
SELECT
    category,
    COUNT(id) AS total_products
FROM
    `bigquery-public-data.thelook_ecommerce.products`
GROUP BY
    category
ORDER BY
    total_products DESC;


-- 4. Mengenal Pelanggan dan Pesanan
-- Tujuan: Melihat detail pelanggan beserta pesanan yang mereka buat.
-- Materi: INNER JOIN, ON, alias tabel
SELECT
    o.order_id,
    o.status AS order_status,
    o.created_at AS order_created_at,
    u.first_name,
    u.last_name
FROM
    `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN
    `bigquery-public-data.thelook_ecommerce.users` AS u
    ON o.user_id = u.id;


-- 5. Analisis Penjualan per Kategori
-- Tujuan: Menghitung total nilai penjualan berdasarkan kategori produk.
-- Materi: JOIN, SUM, GROUP BY, ORDER BY
SELECT
    p.category,
    ROUND(SUM(oi.sale_price), 2) AS total_sales
FROM
    `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN
    `bigquery-public-data.thelook_ecommerce.products` AS p
    ON oi.product_id = p.id
GROUP BY
    p.category
ORDER BY
    total_sales DESC;