-- Run this ONCE in phpMyAdmin (SQL tab) if you installed an earlier version of this package.
-- New installs do not need it, because schema.sql already includes this column.
USE it_device_manager;

ALTER TABLE assets
  ADD COLUMN recv_no INT NULL AFTER alloc_ref,
  ADD INDEX (recv_no);
