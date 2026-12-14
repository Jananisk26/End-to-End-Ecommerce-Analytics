# End-to-End-Ecommerce-Analytics
End-to-End E-Commerce Analytics project using Python, Pandas, PostgreSQL, and SQL to analyze sales performance, customer behavior, product categories, payment methods, and delivery operations using the Olist Brazilian E-Commerce dataset.

# End-to-End E-Commerce Analytics

## Project Overview
This project focuses on analyzing the Olist Brazilian E-Commerce dataset to understand sales performance, customer purchasing behaviour, product category performance, payment methods, and delivery operations.

The goal is to transform raw e-commerce data into meaningful business insights using Python, Pandas, PostgreSQL, and SQL.

## Dataset
- **Source:** [Olist Brazilian E-Commerce Dataset – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- Contains approximately 100,000 orders from a Brazilian e-commerce marketplace.
- Includes customer, order, product, payment, review, seller, and geolocation information.

## Technologies Used
- **Python** – Data cleaning and analysis
- **Pandas & NumPy** – Data manipulation and preprocessing
- **Matplotlib & Seaborn** – Data visualization
- **PostgreSQL** – Database management
- **SQL** – Business data analysis
- **GitHub** – Project version control

## Project Workflow

### 1. Data Collection
- Downloaded the Olist dataset from Kaggle.
- Extracted and loaded nine CSV files using Python.

### 2. Data Cleaning and Preprocessing
- Handled missing values.
- Checked duplicate records.
- Converted date columns into datetime format.
- Standardized ZIP code fields.
- Handled inconsistent and invalid values where appropriate.
- Saved cleaned datasets for further analysis.

### 3. Data Integration
- Combined multiple datasets using Pandas merge operations.
- Connected orders with customers, products, sellers, payments, and reviews.
- Aggregated order-level payment and review information before integration.
- Created an integrated dataset for analysis.

### 4. Exploratory Data Analysis (EDA)
Performed analysis on:
- Monthly and yearly revenue.
- Order status distribution.
- Customer purchasing behaviour.
- Product category performance.
- Payment methods.
- Delivery duration and delays.
- Customer review scores.
- Seller and customer locations.

### 5. PostgreSQL and SQL Analysis
Imported the cleaned datasets into PostgreSQL.

Performed SQL analysis using:
- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate functions
- INNER JOIN and LEFT JOIN
- Monthly revenue analysis
- Monthly order analysis
- Average Order Value (AOV)
- Product category revenue analysis

## Key Business Insights

- Total item-price revenue: R$13.59 million.
- Total orders: 99,441.
- Delivered orders: 96,478.
- Delivery rate: 97.02%.
- Cancellation rate: 0.63%.
- Average review score: 4.09 out of 5.
- Health & Beauty generated the highest revenue among product categories.
- November 2017 recorded the highest monthly revenue at approximately R$1.01 million.
- Credit cards were the most frequently used payment method.

*Note: Revenue and delivery metrics use their respective analysis definitions. Revenue figures represent item prices, not total payment values.*

## Project Status

- [x] Dataset collection
- [x] Data cleaning and preprocessing
- [x] Data integration
- [x] Exploratory Data Analysis
- [x] PostgreSQL database setup and data import
- [x] SQL business analysis (in progress)
- [x] Power BI dashboard
- [x] Final business recommendations and documentation

## Future Improvements
- Build an interactive Power BI dashboard.
- Develop additional SQL business queries.
- Create a consolidated business performance report.
- Present actionable business recommendations.

## Conclusion
This project demonstrates an end-to-end data analytics workflow, from raw dataset preparation and exploratory analysis to relational database management and SQL-based business analysis.

## Repository Structure

```text
End-to-End-Ecommerce-Analytics/
│
├── README.md
├── LICENSE
├── requirements.txt
├── .gitignore
│
├── notebooks/
│   └── End_to_End_E_Commerce_Analytics_Platform.ipynb
│
├── sql/
│   └── ecommerce_analysis.sql
│
├── visualizations/
│
└── reports/
    └── business_insights.md
```

## How to Run

1. Clone this repository.
2. Install the required Python libraries:

   `pip install -r requirements.txt`

3. Open the Jupyter Notebook in Google Colab or Jupyter Notebook.
4. Download the Olist dataset from Kaggle.
5. Update the dataset file paths in the notebook before running the analysis.
6. Use PostgreSQL to execute the SQL queries.


