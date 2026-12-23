CREATE DATABASE freelancer_task_tracker;
USE freelancer_task_tracker;
CREATE TABLE users(
	uid INT AUTO_INCREMENT PRIMARY KEY,
    uname VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phno VARCHAR(15) UNIQUE,
    user_type ENUM('client', 'freelancer', 'admin') NOT NULL,
    
    CONSTRAINT chk_user_name
		CHECK (CHAR_LENGTH(uname) >= 2)
);

CREATE TABLE client(
	client_id INT AUTO_INCREMENT PRIMARY KEY,
    c_name VARCHAR(150) NOT NULL,
    uid INT NOT NULL UNIQUE,
    
    CONSTRAINT fk_client_user
		FOREIGN KEY (uid)
        REFERENCES users(uid)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE freelancer(
	f_id INT AUTO_INCREMENT PRIMARY KEY,
    uid INT NOT NULL UNIQUE,
    specifications VARCHAR(500),
    experience DECIMAL(4,1) DEFAULT 0,
    costing DECIMAL (12,2) NOT NULL,
    portfolio_url VARCHAR(500),
    rating DECIMAL (3,2) DEFAULT 0,
    
    CONSTRAINT fk_freelancer_user
		FOREIGN KEY (uid)
        REFERENCES users(uid)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
        
	CONSTRAINT chk_experience
		CHECK (experience >= 0),
        
	CONSTRAINT chk_costing
		CHECK (costing >= 0),
        
	CONSTRAINT chk_rating
		CHECK (rating >= 0 AND rating <= 5)
);

CREATE TABLE admin (
	a_id INT PRIMARY KEY,
    a_phno VARCHAR(15) NOT NULL UNIQUE,
    
    CONSTRAINT fk_admin_user
		FOREIGN KEY (a_id)
        REFERENCES users(uid)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE contract (
	c_id INT AUTO_INCREMENT PRIMARY KEY,
    f_id INT NOT NULL,
    client_id INT NOT NULL,
    c_details TEXT NOT NULL,
    c_duration INT NOT NULL,
    budget DECIMAL(12,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    
    CONSTRAINT fk_contract_freelancer
		FOREIGN KEY (f_id)
        REFERENCES freelancer(f_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
        
	CONSTRAINT fk_contract_client
		FOREIGN KEY (client_id)
        REFERENCES client(client_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
        
	CONSTRAINT chk_contract_duration
		CHECK (c_duration > 0),
        
	CONSTRAINT chk_contract_budget
		CHECK (budget > 0),
        
	CONSTRAINT chk_contract_dates
		CHECK (end_date >= start_date)
);

CREATE TABLE milestone (
	milestone_id INT AUTO_INCREMENT PRIMARY KEY,
    c_id INT NOT NULL,
    status ENUM('ongoing', 'complete') NOT NULL DEFAULT 'ongoing',
    approval ENUM('verified', 'unverified') NOT NULL DEFAULT 'unverified',
    due_date DATE NOT NULL,
    no_of_subtask INT NOT NULL DEFAULT 0,
    completed_subtask INT NOT NULL DEFAULT 0,
    amount DECIMAL (12, 2) NOT NULL,
    
    CONSTRAINT fk_milestone_contract
		FOREIGN KEY (c_id)
        REFERENCES contract(c_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
        
	CONSTRAINT chk_milestone_contract
		CHECK (
        no_of_subtask >= 0
        AND completed_subtask >= 0
        AND completed_subtask <= no_of_subtask
        ),
        
	CONSTRAINT chk_milestone_amount
		CHECK (amount > 0)
);

CREATE TABLE subtask (
	subtask_id INT AUTO_INCREMENT PRIMARY KEY, 
    milestone_id INT NOT NULL,
    description TEXT NOT NULL,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    
    CONSTRAINT fk_subtask_milestone
		FOREIGN KEY (milestone_id)
        REFERENCES milestone(milestone_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE transactions (
	tid INT AUTO_INCREMENT PRIMARY KEY,
    t_type ENUM('online','NEFT') NOT NULL,
    t_amount DECIMAL(12, 2) NOT NULL,
    t_status ENUM('complete', 'pending') NOT NULL DEFAULT 'pending',
    t_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    c_id INT NOT NULL,
    uid INT NOT NULL,
    milestone_id INT NOT NULL,
    
    CONSTRAINT fk_transactions_contract
		FOREIGN KEY (c_id)
        REFERENCES contract(c_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
        
	CONSTRAINT fk_transactions_user
		FOREIGN KEY (uid)
        REFERENCES users(uid)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
        
	CONSTRAINT fk_transactions_milestone
		FOREIGN KEY (milestone_id)
        REFERENCES milestone(milestone_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
        
	CONSTRAINT chk_transaction_amount
		CHECK (t_amount > 0)
);



        
	

        
	
    



