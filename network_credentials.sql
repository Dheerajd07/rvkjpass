-- 1. Create the credentials table
CREATE TABLE IF NOT EXISTS network_credentials (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    device_or_location VARCHAR(150) NOT NULL,
    network_name VARCHAR(150),
    network_password VARCHAR(255),
    admin_url VARCHAR(150),
    admin_username VARCHAR(100),
    admin_password VARCHAR(255),
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Insert RVK Jaipur network & admin records
INSERT INTO network_credentials 
    (device_or_location, network_name, network_password, admin_url, admin_username, admin_password, notes)
VALUES
    ('PowerBeam', NULL, NULL, NULL, 'admin', 'Admin@12345', 'PowerBeam Admin Password'),
    ('RVK Jaipur Mini Hall', 'Mini_Hall', 'RVK#MiniHall$951', NULL, NULL, NULL, NULL),
    ('Default Router IP', NULL, NULL, '192.168.1.1', NULL, 'Airtel@123', 'Default IP admin access'),
    ('Conference Hall Wifi', 'Conference_Hall', 'Conference#Hall$7110', NULL, NULL, NULL, 'Temporary password: Internet#CH123'),
    ('TP-Link Outdoor', NULL, NULL, NULL, NULL, 'Admin@6587', 'TP LINK OUTDOOR admin password'),
    ('RVK Airtel Fiber', 'Airtel RVK_Jaipur', 'RVK#Floor$9807', NULL, NULL, NULL, NULL),
    ('RVK Jaipur Outdoor', 'RVK Jaipur IT', 'RVKJ#Outdoor$1225', '192.168.0.254', 'admin', 'Admin@6587', 'Jaipur Outdoor RVK Admin Access'),
    ('Net Extender RVK Jaipur', NULL, NULL, '192.168.10.252', 'admin', 'admin', 'Net Extender IP Rvk Jaipur');

-- 3. View all records
SELECT * FROM network_credentials;