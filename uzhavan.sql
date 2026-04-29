-- Users Table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    password VARCHAR(255) NOT NULL, -- hashed password
    role VARCHAR(20) NOT NULL CHECK (role IN ('farmer', 'donor', 'volunteer', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Farmers Table
CREATE TABLE farmers (
    farmer_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    aadhar_no VARCHAR(20) UNIQUE,
    pan_no VARCHAR(20),
    ration_card VARCHAR(20),
    village VARCHAR(100),
    district VARCHAR(100),
    crop_details TEXT,
    loan_amount_required DECIMAL(12,2),
    bank_account_no VARCHAR(30), -- encrypted
    bank_ifsc VARCHAR(20),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
    applied_by_volunteer BOOLEAN DEFAULT FALSE,
    volunteer_name VARCHAR(100), -- Volunteer name if applied by volunteer
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Donors Table
CREATE TABLE donors (
    donor_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    donation_preference VARCHAR(100), -- e.g. crop type / location
    total_donated_amount DECIMAL(12,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Volunteers Table
CREATE TABLE volunteers (
    volunteer_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    id_proof VARCHAR(255),
    reference_contact VARCHAR(100),
    motivation TEXT, -- Why are you interested in this service?
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Donations Table
CREATE TABLE donations (
    donation_id SERIAL PRIMARY KEY,
    donor_id INTEGER,
    farmer_id INTEGER,
    amount DECIMAL(12,2),
    payment_status VARCHAR(20) DEFAULT 'pending' CHECK (payment_status IN ('success', 'failed', 'pending')),
    payment_gateway_txn_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id),
    FOREIGN KEY (farmer_id) REFERENCES farmers(farmer_id)
);

-- Progress Table
CREATE TABLE progress (
    progress_id SERIAL PRIMARY KEY,
    farmer_id INTEGER,
    total_required DECIMAL(12,2),
    total_collected DECIMAL(12,2),
    balance_amount DECIMAL(12,2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(farmer_id)
);

-- Receipts Table
CREATE TABLE receipts (
    receipt_id SERIAL PRIMARY KEY,
    donation_id INTEGER,
    donor_id INTEGER,
    farmer_id INTEGER,
    receipt_url VARCHAR(255),
    issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donation_id) REFERENCES donations(donation_id),
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id),
    FOREIGN KEY (farmer_id) REFERENCES farmers(farmer_id)
);

-- Notifications Table
CREATE TABLE notifications (
    notif_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    notif_type VARCHAR(50) CHECK (notif_type IN ('donation_confirm', 'receipt', 'progress_update', 'fund_received', 'balance_update')),
    message TEXT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'sent')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);