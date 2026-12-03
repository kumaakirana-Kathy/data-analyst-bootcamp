--1. Menampilkan 20 produk pertama beserta nama produk, kategori, departemen, merek, dan harga retail.
SELECT
  name,
  category,
  department,
  brand,
  retail_price
FROM
  `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;

--2. Mencari produk dengan harga retail di atas 100, kemudian mengurutkannya dari harga tertinggi ke terendah.

SELECT
  name,
  category,
  brand,
  retail_price
FROM
  `bigquery-public-data.thelook_ecommerce.products`
WHERE
  retail_price > 100
ORDER BY
 retail_price DESC;

 --3. Menghitung jumlah produk pada setiap kategori, lalu mengurutkannya dari jumlah terbanyak.

SELECT
  category,
  COUNT(*) AS jumlah_produk
FROM
  `bigquery-public-data.thelook_ecommerce.products`
GROUP BY
  category
ORDER BY
  jumlah_produk DESC;

--4. Menggabungkan tabel users dan orders untuk melihat informasi pelanggan beserta pesanannya.

SELECT
  o.order_id AS order_id,
  o.status,
  o.created_at,
  u.first_name,
  u.last_name
FROM
  `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN
  `bigquery-public-data.thelook_ecommerce.users` AS u
ON
  o.user_id = u.id;

  --5. Menghitung total nilai penjualan setiap kategori produk, kemudian mengurutkannya dari yang terbesar.

SELECT
  p.category,
  SUM(oi.sale_price) AS total_penjualan
FROM
  `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN
  `bigquery-public-data.thelook_ecommerce.products` AS p
ON
  oi.product_id = p.id
GROUP BY
  p.category
ORDER BY
  total_penjualan DESC;



