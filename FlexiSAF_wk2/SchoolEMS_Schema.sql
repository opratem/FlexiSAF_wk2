-- ============================================
-- SchoolEMS Database Schema
-- ============================================

-- Employees Table
CREATE TABLE Employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL CHECK (role IN ('Admin', 'Manager', 'Employee')),
    department VARCHAR(100),
    hire_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'Inactive'))
);

-- LeaveRequests Table
CREATE TABLE LeaveRequests (
    leave_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES Employees(employee_id) ON DELETE CASCADE,
    leave_type VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending' CHECK (status IN ('Pending', 'Approved', 'Rejected')),
    CONSTRAINT chk_leave_dates CHECK (start_date <= end_date)
);

-- LeaveApprovals Table
CREATE TABLE LeaveApprovals (
    approval_id SERIAL PRIMARY KEY,
    leave_id INT NOT NULL REFERENCES LeaveRequests(leave_id) ON DELETE CASCADE,
    approved_by INT NOT NULL REFERENCES Employees(employee_id),
    decision VARCHAR(20) NOT NULL CHECK (decision IN ('Approved', 'Rejected')),
    decision_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- AuditLogs Table
CREATE TABLE AuditLogs (
    log_id SERIAL PRIMARY KEY,
    action VARCHAR(255) NOT NULL,
    performed_by INT NOT NULL REFERENCES Employees(employee_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
