# TheLook E-commerce SQL Analysis 🛒

Mini project ini dibuat sebagai bagian dari portofolio **Data Analytics Bootcamp**. Dalam studi kasus ini, saya berperan sebagai Junior Data Analyst di TheLook E-commerce yang bertugas menjawab lima pertanyaan bisnis dasar hingga *intermediate* menggunakan Google BigQuery.

## 📌 Tujuan Project
Memahami karakteristik katalog produk, mengidentifikasi produk segmen premium, mengevaluasi variasi produk per kategori, memetakan data pelanggan dengan pesanan, serta menghitung kontribusi penjualan berdasarkan kategori produk.

## 📊 Dataset
Project ini menggunakan dataset publik di Google BigQuery:
- **Project/Dataset:** `bigquery-public-data.thelook_ecommerce`
- **Tabel yang digunakan:**
  - `products`: Informasi detail produk (nama, kategori, brand, department, harga retail).
  - `users`: Data demografi pelanggan.
  - `orders`: Data transaksi pesanan dan statusnya.
  - `order_items`: Detail item di dalam setiap pesanan beserta harga jual (`sale_price`).

## ❓ Pertanyaan Bisnis
1. **Analisis Produk:** Bagaimana karakteristik 20 produk pertama yang dijual? (`SELECT`, `FROM`, `LIMIT`)
2. **Identifikasi Produk Premium:** Produk apa saja yang memiliki harga retail di atas 100 untuk kebutuhan kampanye marketing? (`WHERE`, `ORDER BY`, `DESC`)
3. **Evaluasi Kategori Produk:** Kategori mana yang memiliki jumlah varian produk terbanyak? (`COUNT`, `GROUP BY`, `ORDER BY`)
4. **Mengenal Pelanggan dan Pesanan:** Siapa saja pelanggan yang melakukan pemesanan dan bagaimana status pesanannya? (`INNER JOIN`, `ON`, *table alias*)
5. **Analisis Penjualan per Kategori:** Kategori produk mana yang memberikan nilai penjualan terbesar? (`JOIN`, `SUM`, `GROUP BY`, `ORDER BY`)

## 💡 Insight Bisnis (Berdasarkan Soal 3 & 5)
> *Catatan: Ganti bagian dalam tanda kurung siku `[...]` dengan hasil asli dari BigQuery kamu.*

1. **Dominasi Katalog Produk vs. Pendapatan:**
   Berdasarkan hasil **Soal 3**, kategori **[Nama Kategori Teratas Soal 3]** memiliki variasi produk terbanyak dengan total **[Jumlah Produk]** item. Namun, jika dibandingkan dengan hasil **Soal 5**, kategori dengan total nilai penjualan terbesar adalah **[Nama Kategori Teratas Soal 5]** dengan total pendapatan sebesar **\$[Total Penjualan]**. *(Jelaskan singkat apakah kategori dengan produk terbanyak otomatis menjadi penghasil uang terbesar, atau justru kategori lain yang lebih efisien).*
2. **Peluang Optimasi Stok & Pemasaran:**
   Kategori seperti **[Sebutkan 1-2 kategori dengan penjualan tinggi tapi jumlah produk tidak terlalu banyak, jika ada]** menunjukkan performa penjualan yang kuat per produknya. Tim Product dan Marketing dapat mempertimbangkan untuk menambah variasi produk atau mengalokasikan anggaran promosi lebih besar pada kategori dengan *revenue* tinggi tersebut, sembari mengevaluasi kategori dengan banyak produk namun penjualan rendah.

## 📂 Struktur Repository
```text
├── README.md                          # Dokumentasi project & insight bisnis
└── thelook_ecommerce_analysis.sql     # Kumpulan query SQL untuk soal 1–5
