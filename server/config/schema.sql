-- ==========================================================
-- 1. CORE TABLES
-- ==========================================================

-- Table: Users (Authentication & Identity)
CREATE TABLE IF NOT EXISTS Users (
    user_id CHAR(36) PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash CHAR(60) NOT NULL,
    oauth_provider VARCHAR(50),
    oauth_id_enc TEXT,
    otp VARCHAR(10),
    is_verified BOOLEAN DEFAULT FALSE,
    otp_expires_at DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
