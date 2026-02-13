SELECT 
    s.product_id,
    k.product_name,
    s.qty,
    k.price,
    -- 1. Adım: Revenue hesaplama
    (s.qty * k.price) AS revenue,
    -- 2. Adım: Kategori ekleme (Eğer tabloda yoksa, isimden manuel kategori atıyoruz)
    CASE 
        WHEN k.product_name LIKE '%Phone%' OR k.product_name LIKE '%Samsung%' THEN 'Electronics'
        WHEN k.product_name LIKE '%T-shirt%' OR k.product_name LIKE '%Jeans%' THEN 'Apparel'
        ELSE 'General' 
    END AS product_category,
    -- 3. Adım: Pencere Fonksiyonu (Kategori bazlı toplam gelir)
    SUM(s.qty * k.price) OVER(PARTITION BY 
        CASE 
            WHEN k.product_name LIKE '%Phone%' OR k.product_name LIKE '%Samsung%' THEN 'Electronics'
            WHEN k.product_name LIKE '%T-shirt%' OR k.product_name LIKE '%Jeans%' THEN 'Apparel'
            ELSE 'General' 
        END
    ) AS category_total_revenue
FROM `course15.circle_sales` AS s
JOIN `course15.circle_stock_kpi` AS k 
    ON s.product_id = k.product_id
ORDER BY revenue DESC;