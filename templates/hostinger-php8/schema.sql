-- ============================================================================
-- ARECT + WEBO — Track B Standalone Schema (Hostinger Web Premium: MySQL 8 / utf8mb4)
-- ============================================================================

CREATE TABLE IF NOT EXISTS site_settings (
    id TINYINT UNSIGNED NOT NULL PRIMARY KEY DEFAULT 1,
    shop_name VARCHAR(180) NOT NULL,
    tagline VARCHAR(255) DEFAULT '',
    about_text TEXT,
    phone VARCHAR(64) DEFAULT '',
    address TEXT,
    open_time VARCHAR(64) DEFAULT '',
    close_time VARCHAR(64) DEFAULT '',
    status_override VARCHAR(24) NOT NULL DEFAULT 'auto',
    notice_enabled TINYINT(1) NOT NULL DEFAULT 0,
    notice_text TEXT,
    media_slots JSON NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS admin_users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(190) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS menu_items (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(180) NOT NULL,
    category VARCHAR(120) NOT NULL DEFAULT 'General',
    price DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    variants JSON NOT NULL,
    description TEXT,
    image_url VARCHAR(512) DEFAULT '',
    is_veg TINYINT(1) NOT NULL DEFAULT 1,
    is_sold_out TINYINT(1) NOT NULL DEFAULT 0,
    sort_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS gallery_photos (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    slot_type VARCHAR(64) NOT NULL DEFAULT 'gallery',
    storage_path VARCHAR(512) NOT NULL,
    public_url VARCHAR(512) NOT NULL,
    caption VARCHAR(255) DEFAULT '',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
