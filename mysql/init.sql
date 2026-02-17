-- Create Keycloak database
CREATE DATABASE IF NOT EXISTS keycloak;

-- Grant privileges to keycloak user
CREATE USER IF NOT EXISTS 'keycloak'@'%' IDENTIFIED BY 'keycloakpassword';
GRANT ALL PRIVILEGES ON keycloak.* TO 'keycloak'@'%';

-- Grant privileges to app user
GRANT ALL PRIVILEGES ON appdb.* TO 'appuser'@'%';

-- Create sample table for the application
USE appdb;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO users (username, email, full_name) VALUES
('john.doe', 'john.doe@example.com', 'John Doe'),
('jane.smith', 'jane.smith@example.com', 'Jane Smith');

INSERT INTO products (name, description, price) VALUES
('Product A', 'Description for Product A', 29.99),
('Product B', 'Description for Product B', 49.99);

FLUSH PRIVILEGES;