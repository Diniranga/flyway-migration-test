-- ==============================
-- V1__init_database.sql
-- Initial database schema (safe create)
-- ==============================

-- Address Table
CREATE TABLE IF NOT EXISTS address (
                                       id SERIAL PRIMARY KEY,
                                       street VARCHAR(255) NOT NULL,
                                       city VARCHAR(100) NOT NULL,
                                       state VARCHAR(100),
                                       country VARCHAR(100) NOT NULL,
                                       postal_code VARCHAR(20)
);

-- Department Table
CREATE TABLE IF NOT EXISTS department (
                                          id SERIAL PRIMARY KEY,
                                          name VARCHAR(150) NOT NULL UNIQUE,
                                          description TEXT
);

-- Employee Table
CREATE TABLE IF NOT EXISTS employee (
                                        id SERIAL PRIMARY KEY,
                                        first_name VARCHAR(100) NOT NULL,
                                        last_name VARCHAR(100) NOT NULL,
                                        email VARCHAR(150) UNIQUE NOT NULL,
                                        phone VARCHAR(20),
                                        hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
                                        department_id INT REFERENCES department(id) ON DELETE SET NULL,
                                        address_id INT REFERENCES address(id) ON DELETE SET NULL
);

-- Mission Table
CREATE TABLE IF NOT EXISTS mission (
                                       id SERIAL PRIMARY KEY,
                                       name VARCHAR(200) NOT NULL,
                                       description TEXT,
                                       start_date DATE NOT NULL,
                                       end_date DATE,
                                       department_id INT REFERENCES department(id) ON DELETE CASCADE
);

-- Employee ↔ Mission (Many-to-Many Relationship)
CREATE TABLE IF NOT EXISTS employee_mission (
                                                employee_id INT NOT NULL,
                                                mission_id INT NOT NULL,
                                                assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
                                                role VARCHAR(100),

                                                PRIMARY KEY (employee_id, mission_id),

                                                CONSTRAINT fk_employee
                                                    FOREIGN KEY (employee_id)
                                                        REFERENCES employee(id)
                                                        ON DELETE CASCADE,

                                                CONSTRAINT fk_mission
                                                    FOREIGN KEY (mission_id)
                                                        REFERENCES mission(id)
                                                        ON DELETE CASCADE
);
