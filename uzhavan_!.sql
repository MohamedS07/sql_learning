CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('farmer','donor','volunteer','admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE volunteers (
    volunteer_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    id_proof VARCHAR(255) NOT NULL,
    reference_contact VARCHAR(100),
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_volunteer_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
CREATE TABLE farmers (
    farmer_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    aadhar_no VARCHAR(20),
    pan_no VARCHAR(20),
    ration_card VARCHAR(20),
    village VARCHAR(100),
    district VARCHAR(100),
    crop_details TEXT,
    loan_amount_required NUMERIC(12,2) NOT NULL,
    bank_account_no VARCHAR(50),
    bank_ifsc VARCHAR(20),
    applied_by_volunteer BOOLEAN DEFAULT FALSE,
    volunteer_id INT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_farmer_user FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_farmer_volunteer FOREIGN KEY (volunteer_id) REFERENCES volunteers(volunteer_id) ON DELETE SET NULL
);
CREATE TABLE donors (
    donor_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    donation_preference TEXT,
    total_donated_amount NUMERIC(12,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_donor_user FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

CREATE TABLE donations (
    donation_id SERIAL PRIMARY KEY,
    donor_id INT NOT NULL,
    farmer_id INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'pending' CHECK (payment_status IN ('success','failed','pending')),
    payment_gateway_txn_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_donation_donor FOREIGN KEY (donor_id) REFERENCES Donors(donor_id) ON DELETE CASCADE,
    CONSTRAINT fk_donation_farmer FOREIGN KEY (farmer_id) REFERENCES Farmers(farmer_id) ON DELETE CASCADE
);
CREATE TABLE progress (
    progress_id SERIAL PRIMARY KEY,
    farmer_id INT NOT NULL,
    total_required NUMERIC(12,2) NOT NULL,
    total_collected NUMERIC(12,2) DEFAULT 0,
    balance_amount NUMERIC(12,2) GENERATED ALWAYS AS (total_required - total_collected) STORED,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_progress_farmer FOREIGN KEY (farmer_id) REFERENCES Farmers(farmer_id) ON DELETE CASCADE
);
CREATE TABLE receipts (
    receipt_id SERIAL PRIMARY KEY,
    donation_id INT NOT NULL,
    donor_id INT NOT NULL,
    farmer_id INT NOT NULL,
    receipt_url VARCHAR(255),
    issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_receipt_donation FOREIGN KEY (donation_id) REFERENCES Donations(donation_id) ON DELETE CASCADE,
    CONSTRAINT fk_receipt_donor FOREIGN KEY (donor_id) REFERENCES Donors(donor_id) ON DELETE CASCADE,
    CONSTRAINT fk_receipt_farmer FOREIGN KEY (farmer_id) REFERENCES Farmers(farmer_id) ON DELETE CASCADE
);
CREATE TABLE admin (
    admin_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    permissions TEXT,
    CONSTRAINT fk_admin_user FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);


CREATE TABLE notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    message TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'unread' CHECK (status IN ('unread','read')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_notification_user FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);


ALTER TABLE farmers
RENAME COLUMN  volunteer_id TO volunteer_name;
 
ALTER TABLE farmers
ALTER COLUMN volunteer_name TYPE VARCHAR(40);

ALTER TABLE users
ADD COLUMN  role_id VARCHAR(255);

DROP TABLE admin




