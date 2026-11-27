-- Run this ONCE in phpMyAdmin (SQL tab) if you installed the earlier version of this package.
-- New installs do not need it, because schema.sql already includes these columns.
USE it_device_manager;

ALTER TABLE users
  ADD COLUMN role        VARCHAR(20) NOT NULL DEFAULT 'User' AFTER password_hash,
  ADD COLUMN permissions TEXT NULL AFTER role;

-- Your existing account becomes the Super Admin
UPDATE users SET role = 'Super Admin' ORDER BY id LIMIT 1;
