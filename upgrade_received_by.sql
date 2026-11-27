-- Run this ONCE in phpMyAdmin (SQL tab) if you installed an earlier version of this package.
-- New installs do not need it, because schema.sql already includes this column.
USE it_device_manager;

ALTER TABLE assets
  ADD COLUMN recv_by VARCHAR(150) NULL AFTER alloc_remarks;
