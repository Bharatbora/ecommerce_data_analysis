# Sales and Customer Analytics

This project focuses on analyzing sales, customer behavior, and product performance for a retail business. The goal is to use SQL queries to extract insights from a star-schema data model and answer critical business questions around sales, payments, customer activity, and store performance.

---

## Project Objective

The objectives of this project are to:

* Understand **sales trends over time** (monthly, yearly, seasonal).
* Identify **top customers** and their lifetime value.
* Explore **payment method preferences** (Cash, Card, Mobile, etc.).
* Track **store-level performance** and regional sales.
* Highlight **best-selling products and suppliers**.
* Build a foundation for future reporting dashboards (Power BI / Tableau).

---

## Dataset Overview

## ERD (Schema Overview)

![ERD](erd.png)

The dataset follows a **star schema** design with the following tables:

* **fact_table**: Central table capturing sales transactions, including `payment_id`, `customer_id`, `product_id`, `store_id`, `time_id`, `quantity`, `unit_price`, and `total_price`.
* **customers**: Customer details (`customer_id`, `name`, `contact_no`, `nid`).
* **products**: Product details (`product_id`, `product_name`, `description`, `unit_price`, `main_country`, `supplier`, `unit`).
* **stores**: Store details (`store_id`, `division`, `district`, `upazila`).
* **payments**: Payment details (`payment_id`, `trans_type`, `bank_name`).
* **time**: Time dimension (`time_id`, `date`, `hour`, `day`, `week`, `month`, `quarter`, `year`).



---

## Tools Used

* **PostgreSQL** for database management and SQL queries.
* **pgAdmin** for query execution and schema visualization.
* **Data Modeling**: Star schema optimized for analytics.
* (Optional) **Power BI/Tableau** can be used for dashboarding.

---

## SQL Analysis Performed

The analysis includes key queries such as:

* **Monthly Sales Trends**: Units sold and sales revenue by month.
* **Top Customers**: Top 10 customers by total spend.
* **Payment Preferences**: Share of each payment method.
* **Average Order Value (AOV)**: Tracked yearly.
* **High-Value Customers (Last 6 Months)**: Orders and spend by active customers.
* **Top Suppliers**: Suppliers generating most revenue.
* **Best-Selling Products**: By sales volume and by revenue.
* **Customer Lifetime Value (CLV)**: Spend and order frequency per customer.
* **Daily Store Sales**: Product and unit sales by date and store.
* **Recent Product Trends**: Top 10 products by revenue in the last 90 days.

---

## Files Included

* `sql_analysis.sql`: SQL queries for extracting insights.
* `table_creation.sql`: SQL queries for creating required tables.
* `erd.png`: Entity-Relationship Diagram of the database schema.
* `README.md`: Project documentation.

---

## Future Improvements

* Develop interactive **dashboards** for real-time monitoring.
* Extend analysis with **predictive models** (e.g., forecasting demand, customer segmentation).
* Add more granular data (e.g., promotions, discounts, returns) for deeper insights.

---




