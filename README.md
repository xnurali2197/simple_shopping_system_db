# Grocery Database

Ushbu loyiha oziq-ovqat mahsulotlari uchun kichik ma’lumotlar bazasini yaratadi. Bazada 3 ta asosiy jadval mavjud: **categories**, **suppliers** va **products**.

## Jadval tuzilmalari

### 1. categories
- `id` – Primary Key, avtomatik oshib boradi.  
- `name` – Kategoriya nomi (unique, not null).  
- `description` – Izoh (ixtiyoriy).  

### 2. suppliers
- `id` – Primary Key.  
- `company_name` – Yetkazib beruvchi kompaniya nomi (unique).  
- `phone` – Telefon raqami (unique, max 14 belgidan oshmasligi kerak).  
- `address` – Manzil.  

### 3. products
- `id` – Primary Key.  
- `name` – Mahsulot nomi (unique).  
- `category_id` – Mahsulot kategoriyasi (foreign key → categories.id).  
- `supplier_id` – Yetkazib beruvchi (foreign key → suppliers.id).  
- `price` – Narx (manfiy bo‘lishi mumkin emas).  

## Dastlabki ma’lumotlar

- **Categories**: Fruits, Vegetables, Meat, Milk, Flour  
- **Suppliers**: Tashkent Fruits, Fergana Vegetables, Andijan Meat, Samarkand Milk, Qashqadaryo Flour  
- **Products**: Apple, Carrot, Beef, Milk, Wheat flour  


