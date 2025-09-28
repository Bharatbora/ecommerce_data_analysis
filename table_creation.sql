CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    description VARCHAR(100),
    unit_price NUMERIC(10,2) NOT NULL,
    main_country VARCHAR(50),
    supplier VARCHAR(100),
    unit VARCHAR(20)
);

CREATE TABLE customers (
	customer_id VARCHAR(50) PRIMARY KEY, 
	name VARCHAR(50),
	contact_no BIGINT,
	nid BIGINT
);

CREATE TABLE stores (
	store_id VARCHAR(25) PRIMARY KEY,
	division TEXT,
	district TEXT, 
	upazila TEXT
);

CREATE TABLE time(
	time_id VARCHAR(25) PRIMARY KEY,
	date TIMESTAMP, 
	hour INT, 
	day INT,
	week VARCHAR(25),
	month INT,
	quarter VARCHAR(25),
	year INT
);

CREATE TABLE payments( 
	payment_id VARCHAR(25) PRIMARY KEY,
	trans_type TEXT,
	bank_name TEXT
);

CREATE TABLE fact_table (
	payment_id VARCHAR(25) NOT NULL,
	customer_id VARCHAR(25) NOT NULL,
	time_id VARCHAR(25) NOT NULL,
	product_id VARCHAR(25) NOT NULL,
	store_id VARCHAR(25) NOT NULL,
	quantity INT,
	unit TEXT,
	unit_price FLOAT,
	total_price FLOAT,

	CONSTRAINT fk_payments
	FOREIGN KEY (payment_id)
	REFERENCES payments(payment_id)
	ON DELETE RESTRICT
	ON UPDATE CASCADE,

	CONSTRAINT fk_products
	FOREIGN KEY (product_id)
	REFERENCES products(product_id)
	ON DELETE RESTRICT
	ON UPDATE CASCADE,

	CONSTRAINT fk_customers
	FOREIGN KEY (customer_id)
	REFERENCES customers(customer_id)
	ON DELETE RESTRICT
	ON UPDATE CASCADE,

	CONSTRAINT fk_stores
	FOREIGN KEY (store_id)
	REFERENCES stores(store_id)
	ON DELETE RESTRICT 
	ON UPDATE CASCADE,

	CONSTRAINT fk_time 
	FOREIGN KEY (time_id)
	REFERENCES time(time_id)
	ON DELETE RESTRICT
	ON UPDATE CASCADE	
);

SELECT * FROM fact_table;

