-- IT Device Manager - MySQL schema (XAMPP / phpMyAdmin)
-- Import this file in phpMyAdmin: Import tab > choose file > Go

CREATE DATABASE IF NOT EXISTS it_device_manager
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE it_device_manager;

CREATE TABLE IF NOT EXISTS users (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  username      VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role          VARCHAR(20)  NOT NULL DEFAULT 'User',   -- 'Super Admin' or 'User'
  permissions   TEXT NULL,                              -- JSON list of menus, e.g. ["Dashboard","Receive"]
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Receive > Source dropdown
CREATE TABLE IF NOT EXISTS sources (
  id         BIGINT PRIMARY KEY,
  name       VARCHAR(150) NOT NULL,
  kind       VARCHAR(50)  NOT NULL DEFAULT '',
  sort_order INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;

-- Category menu: list names (Device Type, Condition, Allocate To, Employee, Depot ...)
CREATE TABLE IF NOT EXISTS categories (
  name VARCHAR(100) PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS category_items (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  category   VARCHAR(100) NOT NULL,
  item       VARCHAR(255) NOT NULL,
  sort_order INT NOT NULL DEFAULT 0,
  FOREIGN KEY (category) REFERENCES categories(name) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Category menu: Device Type > Brand > Model (model is NULL for a brand with no models yet)
CREATE TABLE IF NOT EXISTS catalog_items (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  device_type VARCHAR(100) NOT NULL,
  brand       VARCHAR(100) NOT NULL,
  model       VARCHAR(150) NULL,
  sort_order  INT NOT NULL DEFAULT 0,
  INDEX (device_type, brand)
) ENGINE=InnoDB;

-- One row per physical device
CREATE TABLE IF NOT EXISTS assets (
  id             INT PRIMARY KEY,               -- number part of the Device ID (1 = IT-00001)
  tag            VARCHAR(30)  NOT NULL,         -- Device ID, e.g. IT-00001 (kept for the whole life of the device)
  device_type    VARCHAR(100) NOT NULL DEFAULT '',
  brand          VARCHAR(100) NOT NULL DEFAULT '',
  model_name     VARCHAR(150) NOT NULL DEFAULT '',
  model_full     VARCHAR(255) NOT NULL DEFAULT '',
  serial_no      VARCHAR(150) NOT NULL DEFAULT '',
  source_id      BIGINT NULL,
  receive_ref    VARCHAR(150) NOT NULL DEFAULT '',
  received_date  DATE NULL,
  condition_name VARCHAR(50)  NOT NULL DEFAULT '',
  status         VARCHAR(30)  NOT NULL DEFAULT 'In stock',   -- In stock / Allocated / Repair / Damage
  holder         VARCHAR(255) NOT NULL DEFAULT '',
  alloc_to_type  VARCHAR(100) NULL,
  alloc_to_name  VARCHAR(150) NULL,
  alloc_date     DATE NULL,
  alloc_id       BIGINT NULL,
  alloc_no       INT NULL,                      -- Allocation ID number (ALLC-0001 = 1)
  alloc_ref      VARCHAR(150) NULL,
  recv_no        INT NULL,                      -- Receive ID number (RC-00001 = 1)
  recv_name      VARCHAR(150) NULL,             -- optional supplier or other name on the receive
  alloc_remarks  VARCHAR(255) NULL,             -- optional remarks typed in the Allocate Device form
  recv_by        VARCHAR(150) NULL,             -- who received the items (Receive Item form)
  FOREIGN KEY (source_id) REFERENCES sources(id) ON DELETE SET NULL,
  INDEX (tag), INDEX (status), INDEX (serial_no), INDEX (device_type), INDEX (alloc_ref), INDEX (recv_no)
) ENGINE=InnoDB;

-- One row per allocation (a single or multi-device allocation sharing a reference no.)
CREATE TABLE IF NOT EXISTS allocations (
  id           BIGINT PRIMARY KEY,
  alloc_no     INT NOT NULL DEFAULT 0,        -- Allocation ID number (ALLC-0001 = 1)
  reference_no VARCHAR(150) NOT NULL DEFAULT '',
  to_type      VARCHAR(100) NOT NULL DEFAULT '',
  to_name      VARCHAR(150) NOT NULL DEFAULT '',
  alloc_date   DATE NULL,
  INDEX (reference_no), INDEX (alloc_date)
) ENGINE=InnoDB;

-- Log Activity / device history
CREATE TABLE IF NOT EXISTS asset_history (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  asset_id   INT NOT NULL,
  seq        INT NOT NULL,
  event_date DATE NULL,
  event_time VARCHAR(10) NOT NULL DEFAULT '',
  note       TEXT NOT NULL,
  FOREIGN KEY (asset_id) REFERENCES assets(id) ON DELETE CASCADE,
  INDEX (event_date)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS app_counters (
  name VARCHAR(50) PRIMARY KEY,
  val  BIGINT NOT NULL DEFAULT 0
) ENGINE=InnoDB;
