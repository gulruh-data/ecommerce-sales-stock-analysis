# 📊 E-Commerce Sales & Stock Performance Analysis

## 🎯 Project Overview
Bu projede, bir e-ticaret platformunun satış ve stok verilerini entegre ederek finansal performans analizleri gerçekleştirdim. Yaklaşık 20.000 satırlık veri seti üzerinde SQL tekniklerini kullanarak stratejik içgörüler (insights) ürettim.

## 🛠️ Tech Stack & Skills
- **Tool:** Google BigQuery
- **Techniques:** - `JOIN` operations for data integration
  - `CASE WHEN` for dynamic product categorization
  - `Window Functions` (`SUM() OVER`) for category-based financial reporting
  - `Calculated Fields` for revenue metrics

## 🔍 Key Analysis Steps
1. **Data Integration:** Sales ve Stock tabloları `product_id` üzerinden birleştirildi.
2. **Revenue Calculation:** Adet (`qty`) ve fiyat (`price`) kullanılarak toplam gelir hesaplandı.
3. **Product Categorization:** Ürün isimlerinden yola çıkarak "Electronics", "Apparel" gibi kategoriler dinamik olarak oluşturuldu.
4. **Performance Benchmarking:** Her ürünün kendi kategorisindeki toplam ciro içindeki yeri pencere fonksiyonları ile analiz edildi.

## 📈 Sample Output
Sorgu sonucunda elde edilen temel metrikler:
- `product_id`: Ürün kimliği
- `revenue`: Toplam satış geliri
- `product_category`: Dinamik ürün grubu
- `category_total_revenue`: Kategorinin toplam cirosu
