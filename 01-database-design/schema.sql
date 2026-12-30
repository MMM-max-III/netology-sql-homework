-- PostgreSQL DDL для нормализованной модели данных по отчёту hw-12-1.xlsx

CREATE TABLE unit_types (
    unit_type_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE structural_units (
    unit_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    unit_type_id SMALLINT NOT NULL REFERENCES unit_types(unit_type_id),
    UNIQUE (name, unit_type_id)
);

CREATE TABLE positions (
    position_id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE branches (
    branch_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    address TEXT NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    position_id SMALLINT NOT NULL REFERENCES positions(position_id),
    unit_id INTEGER NOT NULL REFERENCES structural_units(unit_id),
    hire_date DATE NOT NULL,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id)
);

CREATE TABLE projects (
    project_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(250) NOT NULL UNIQUE
);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE INDEX idx_employees_position_id ON employees(position_id);
CREATE INDEX idx_employees_unit_id ON employees(unit_id);
CREATE INDEX idx_employees_branch_id ON employees(branch_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
