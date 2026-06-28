-- DANAD SERVICE - Backend Database Schema
-- Paynet cheklari va to'lovlarni saqlash uchun

-- Foydalanuvchilar jadvali
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Buyurtmalar (Orders) jadvali
CREATE TABLE orders (
    id VARCHAR(20) PRIMARY KEY,                    -- DN-78429103
    user_id INTEGER,
    user_username VARCHAR(50),
    package_id INTEGER,
    amount INTEGER NOT NULL,                       -- 520 Almaz
    price INTEGER NOT NULL,                        -- 56000 so'm
    game VARCHAR(50) NOT NULL,
    player_id VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Kutilmoqda',       -- Kutilmoqda | Bajarildi | Rad etildi
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Paynet cheklari jadvali (asosiy talab)
CREATE TABLE paynet_receipts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id VARCHAR(20) NOT NULL,
    receipt_number VARCHAR(50),                    -- Paynet chek raqami
    receipt_image_path TEXT,                       -- Yuklangan rasm yo'li yoki base64
    receipt_image_name VARCHAR(255),
    note TEXT,                                     -- Qo'shimcha izoh
    uploaded_by VARCHAR(50),                       -- user_username
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified BOOLEAN DEFAULT FALSE,
    verified_by VARCHAR(50),
    verified_at TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

-- To'lov usullari (qo'shimcha)
CREATE TABLE payment_methods (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(50) NOT NULL,                     -- Uzcard, Payme, Click
    type VARCHAR(20) DEFAULT 'card'                -- card | wallet | cash
);

-- Admin loglari (ixtiyoriy)
CREATE TABLE admin_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    admin_username VARCHAR(50),
    action VARCHAR(100),
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexlar tezlik uchun
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_paynet_receipts_order_id ON paynet_receipts(order_id);
CREATE INDEX idx_paynet_receipts_receipt_number ON paynet_receipts(receipt_number);