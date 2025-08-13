-- สร้าง extension ที่จำเป็น
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- สร้าง index สำหรับ performance
-- (n8n จะสร้าง table เองหลังจากเริ่มต้น)

-- สร้าง user สำหรับ monitoring (optional)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_user WHERE usename = 'n8n_monitor') THEN
        CREATE USER n8n_monitor WITH PASSWORD 'monitor123';
        GRANT CONNECT ON DATABASE n8n TO n8n_monitor;
        GRANT SELECT ON ALL TABLES IN SCHEMA public TO n8n_monitor;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO n8n_monitor;
END IF;
END
$$;