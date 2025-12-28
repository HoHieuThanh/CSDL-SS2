CREATE DATABASE vpbank_db;
USE vpbank_db;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    cccd CHAR(12) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Account (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_number CHAR(14) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0,

    CONSTRAINT chk_balance CHECK (balance >= 0),
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Partner (
    partner_id INT PRIMARY KEY AUTO_INCREMENT,
    partner_name VARCHAR(100) NOT NULL UNIQUE,
    bank_account VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE TuitionBill (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    partner_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'UNPAID',

    CONSTRAINT chk_bill_amount CHECK (amount > 0),
    CONSTRAINT fk_bill_partner FOREIGN KEY (partner_id) REFERENCES Partner(partner_id)
);

CREATE TABLE Transaction (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    bill_id INT NOT NULL UNIQUE,
    amount DECIMAL(15,2) NOT NULL,
    transaction_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_transaction_amount CHECK (amount > 0),
    CONSTRAINT fk_transaction_account FOREIGN KEY (account_id) REFERENCES Account(account_id),
    CONSTRAINT fk_transaction_bill FOREIGN KEY (bill_id) REFERENCES TuitionBill(bill_id)
);
