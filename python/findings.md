# Olist E-commerce Analytics – Python EDA Findings

## 1\. Project Overview

This project analyzes the Olist Brazilian e-commerce dataset to understand sales performance, customer behavior, product performance, delivery operations, and customer satisfaction.

The analysis uses Python for exploratory data analysis (EDA), supported by Excel, PostgreSQL, and Power BI.

## 2\. Project Objectives

- Analyze monthly orders, revenue, and average order value.  
- Understand customer distribution and purchasing patterns.  
- Identify high-performing product categories.  
- Evaluate seller performance.  
- Analyze delivery time and late-delivery patterns.  
- Understand the relationship between delivery performance and customer satisfaction.  
- Identify actionable business insights and recommendations.

## 3\. Tools and Technologies

- Python  
- Pandas and NumPy  
- Matplotlib and Seaborn  
- Google Colab  
- Excel and Power Query  
- PostgreSQL  
- Power BI

## 4\. Data Quality Findings

### Orders

- Total records: 99,441.  
- No duplicate order IDs were identified.  
- 160 missing approval timestamps.  
- 1,783 missing carrier-delivery timestamps.  
- 2,965 missing customer-delivery timestamps.  
- Missing timestamps were retained because they can reflect order statuses and incomplete delivery processes.

### Customers

- Total records: 99,441.  
- No missing values in the cleaned dataset.  
- Customer ID is unique.  
- Repeated customer unique IDs were identified and retained because one customer can have multiple customer records.

### Order Items

- Total records: 112,650.  
- No missing values in the cleaned dataset.  
- The combination of order ID and order item ID is unique.  
- Zero-freight records were retained.

### Payments

- Total records: 103,886.  
- No missing values in the cleaned dataset.  
- The combination of order ID and payment sequence is unique.  
- Zero payment values and zero installments were retained for review.

### Reviews

- Total records: 99,224.  
- Review titles contain 87,656 missing values.  
- Review messages contain 58,247 missing values.  
- Missing written feedback was retained because review scores still provide useful satisfaction information.

### Products

- Total records: 32,951.  
- 610 records have missing category and product-description metadata.  
- Two records have missing physical measurements.  
- These missing values were not replaced with invented data.

### Sellers

- Total records: 3,095.  
- No missing values or duplicate seller IDs were identified.

### Geolocation

- Exact duplicate records and suspicious coordinate records were removed during cleaning.  
- Final cleaned dataset: 738,305 records.

### Overall Data Quality Approach

- Checked missing values, duplicates, data types, and relationships.  
- Valid records were retained wherever possible.  
- Missing values were not automatically treated as errors.  
- Data cleaning decisions were based on the meaning of each field.

## 5\. Sales and Revenue Insights

### Overall Business Performance

- Total orders: 99,441.  
- Delivered orders: 96,478.  
- Canceled orders: 625\.  
- Delivery rate: 97.02%.  
- Cancellation rate: 0.63%.

### Revenue Performance

- Total delivered-order payment value: R\$15,422,461.77.  
- Delivered orders with payment records: 96,477.  
- Average order value (AOV): R\$159.86.

### Payment Method Analysis

- Credit cards accounted for approximately 73.92% of payment records.  
- Boleto accounted for approximately 19.04%.  
- Vouchers accounted for approximately 5.56%.  
- Debit cards accounted for approximately 1.47%.

Credit cards were the dominant payment method by transaction count and total payment value.

### Monthly Trends

- Monthly order volume and revenue generally increased from 2017 into 2018\.  
- November 2017 recorded a strong increase in orders and revenue.  
- Monthly AOV generally fluctuated between approximately R\$150 and R\$170.  
- Revenue growth was more closely associated with increasing order volume than with a consistent increase in AOV.

### Analysis Limitations

- Revenue is based on recorded payment values for delivered orders.  
- AOV is calculated using delivered orders with payment records.  
- The final months of the dataset have incomplete or unusually sparse observations and should not be interpreted as normal business trends.

## 6\. Customer Insights

### Customer Analysis

- Total customer records: 99,441.  
- Unique customer identities: 96,096.  
- Customer IDs are unique, while customer unique IDs can repeat.  
- 2,997 customer identities had multiple customer records.  
- Approximately 3.12% of unique customer identities had multiple records.

### Geographical Distribution

The top three states by customer record count were:

1. Sao Paulo (SP): 41,746.  
2. Rio de Janeiro (RJ): 12,852.  
3. Minas Gerais (MG): 11,635.

These three states represented approximately 66.6% of all customer records.

### City-Level Analysis

The cities with the highest customer counts included:

- Sao Paulo: 15,540.  
- Rio de Janeiro: 6,882.  
- Belo Horizonte: 2,773.  
- Brasilia: 2,131.  
- Curitiba: 1,521.

### Customer Revenue

- Sao Paulo generated the highest delivered-order revenue: approximately R\$5.77 million.  
- Rio de Janeiro generated approximately R\$2.06 million.  
- Minas Gerais generated approximately R\$1.82 million.

### Repeat Purchasing

Based on delivered orders:

- Unique customers: 93,358.  
- Repeat customers: 2,801.  
- Repeat customer rate: approximately 3.00%.

This is a repeat-purchase measure within the available dataset, not a cohort-retention analysis.

### Business Interpretation

Customer activity and revenue were concentrated in a small number of Brazilian states, especially Sao Paulo. This indicates the importance of regional demand when planning marketing and logistics.

## 7\. Product and Seller Insights

### Product Category Performance

Top product categories by delivered item-price revenue:

| Category | Revenue (R\$) |
| :---- | ----: |
| Health and Beauty | 1,233,131.72 |
| Watches and Gifts | 1,166,176.98 |
| Bed, Bath and Table | 1,023,434.76 |
| Sports and Leisure | 954,852.55 |
| Computers and Accessories | 888,724.61 |

Health and Beauty generated the highest category revenue.

### Product Pricing

- The overall item price distribution was right-skewed.  
- Most products had prices below R\$200.  
- Average item price: approximately R\$120.65.  
- Median item price: approximately R\$74.99.  
- Maximum recorded item price: R\$6,735.

The difference between the mean and median indicates that a relatively small number of expensive items influence the average.

### Seller Performance

- Seller performance varied considerably by revenue and order volume.  
- The highest-revenue seller generated approximately R\$226,987.93 in delivered item-price revenue.  
- Some sellers had high average revenue per order but very few orders.

Seller comparisons should consider both revenue and order volume. A high average based on one or two orders does not necessarily indicate consistently strong performance.

### Business Interpretation

- High-revenue categories can be prioritized for inventory planning.  
- Sellers should be evaluated using revenue, order volume, and consistency rather than a single metric.  
- Product pricing is highly variable across categories.

## 8\. Delivery and Logistics Insights

### Overall Delivery Performance

- Average delivery duration: 12.56 days.  
- Median delivery duration: 10.22 days.  
- Early deliveries: 88,644.  
- Late deliveries: 7,826.  
- Early delivery rate: 91.89%.  
- Late delivery rate: 8.11%.  
- On-time deliveries: 0 under the strict date comparison used.

### Estimated vs Actual Delivery

- Average actual delivery was 11.18 days earlier than the estimated date.  
- Delivery performance was classified by comparing the actual customer delivery date with the estimated delivery date.

### Delivery Duration by State

- Sao Paulo had one of the shortest average delivery durations: approximately 8.76 days.  
- Roraima had the longest average among the states analyzed: approximately 29.39 days.

This indicates substantial geographical variation in delivery speed.

### Freight Analysis

- Average freight value: approximately R\$19.99.  
- Median freight value: approximately R\$16.26.  
- Price and freight value had a positive correlation of approximately 0.414.

Freight value represents the shipping charge recorded in the dataset, not the seller's actual logistics cost.

### Business Interpretation

- Delivery performance varies across geographical regions.  
- Logistics planning should account for longer delivery routes.  
- Estimated delivery dates should be realistic and region-specific.  
- Late deliveries deserve attention because they are associated with substantially lower customer review scores.

### Analysis Limitations

- Delivery duration was calculated only for delivered orders with valid purchase and customer-delivery timestamps.  
- Extreme delivery durations were retained rather than automatically removed.  
- Correlation does not establish causation.

## 9\. Customer Reviews and Satisfaction

### Overall Review Distribution

- Average review score: approximately 4.16 for the delivered-order review analysis.  
- 5-star reviews: 57,066.  
- 4-star reviews: 18,987.  
- 1-star reviews: 9,406.  
- 2-star reviews: 2,941.  
- 3-star reviews: 7,961.  
- Approximately 78.92% of review records received 4 or 5 stars.

### Delivery Performance and Satisfaction

| Delivery Performance | Average Review Score |
| :---- | ----: |
| Early | 4.29 |
| Late | 2.57 |

Late deliveries were associated with substantially lower review scores.

### Review Score Distribution by Delivery Performance

- Early deliveries: 9.23% of reviews were 1 or 2 stars.  
- Late deliveries: 54.03% of reviews were 1 or 2 stars.  
- Approximately 62.43% of early-delivery reviews were 5 stars.  
- Only 22.22% of late-delivery reviews were 5 stars.

### Payment Value and Delivery

- Average payment value for early deliveries: R\$158.72.  
- Average payment value for late deliveries: R\$172.73.  
- Correlation between payment value and delivery duration: approximately 0.07.

The weak correlation suggests little linear relationship between payment value and delivery duration in this dataset.

### Business Interpretation

- Delivery reliability is strongly associated with customer satisfaction.  
- Late deliveries are associated with a much higher share of negative reviews.  
- Improving delivery communication and logistics may help improve the customer experience.

### Analysis Limitations

- Review records are not always equivalent to unique orders.  
- Some orders have multiple review records.  
- These are observational associations and do not prove causation.

## 10\. Business Recommendations

### 1\. Improve Delivery Reliability

Late deliveries had a much lower average review score than early deliveries. Prioritize logistics improvements in regions with longer delivery durations.

### 2\. Focus on High-Revenue Categories

Health and Beauty, Watches and Gifts, and Bed, Bath and Table were among the highest-revenue categories. Monitor inventory and demand for these categories.

### 3\. Strengthen Regional Strategy

Sao Paulo generated the highest customer count and revenue. Use regional sales patterns to guide marketing and distribution decisions.

### 4\. Improve Customer Retention

The delivered-order repeat customer rate was approximately 3%. Investigate opportunities for loyalty programs, personalized offers, and repeat-purchase campaigns.

### 5\. Monitor Seller Performance

Evaluate sellers using total revenue, order volume, average order value, and consistency. Avoid relying only on average revenue per order.

### 6\. Review Delivery Estimates

Actual deliveries were, on average, earlier than estimated. Improve estimated delivery accuracy while maintaining realistic delivery promises.

### 7\. Monitor Customer Satisfaction

Track review scores alongside delivery performance to identify operational issues that affect customer experience.

## 11\. Conclusion

The analysis shows that Olist had a high overall delivery rate and strong revenue concentration in key regions and product categories. However, repeat purchasing was relatively low, and late deliveries were associated with substantially lower customer satisfaction.

The findings suggest that improving delivery reliability, strengthening customer retention, and monitoring category and regional performance are important opportunities for business improvement.

## 12\. Project Limitations

- The analysis covers only the period represented in the dataset.  
- The final months contain incomplete or unusually sparse observations.  
- Missing values were retained where they had business meaning.  
- Review records can include multiple entries for the same order.  
- Correlations and observed relationships do not prove causation.  
- Payment value is not necessarily equal to item revenue.  
- Freight value is a shipping charge, not actual logistics cost.  
- Repeat purchasing is measured within the available observation period and is not a cohort-retention metric.

&nbsp;

## 13. Power BI Dashboard Insights

The Power BI dashboard presents the project findings across four interactive pages.

### 13.1 Executive Overview
- Delivered Revenue: R$15.42 million
- Total Orders: 99,441
- Delivered Average Order Value: R$159.86
- Delivery Rate: 97.02%
- Cancellation Rate: 0.63%
- Repeat Customer Rate: approximately 3.00% (delivered customers only)

The page provides monthly revenue and order trends, order status distribution, and monthly average order value. Year and customer state slicers allow users to explore performance across different periods and regions.

### 13.2 Sales and Product Analysis
- Delivered Product Revenue: approximately R$13.22 million (item price only, excluding freight)
- Product Categories: 71
- Sellers: 3,095
- Average Item Price: approximately R$120.65

The page highlights top product categories, top sellers, revenue by payment method, monthly product revenue, and category revenue contribution. Users can filter the analysis by year, product category, payment method, and customer state.

### 13.3 Customer and Regional Analysis
- Total Unique Customers: 96,096 (all order statuses)
- Delivered Unique Customers: 93,358
- Repeat Customers: 2,801 (delivered orders only)
- Repeat Customer Rate: approximately 3.00%

The page examines customer distribution by state, delivered revenue by state, and customer purchase frequency. Customer activity is concentrated in São Paulo, Rio de Janeiro, and Minas Gerais.

### 13.4 Delivery and Customer Satisfaction
- Average Delivery Time: approximately 12.56 days
- Early Delivery Rate: 91.89%
- Late Delivery Rate: 8.11%
- Average Review Score: approximately 4.16

Key findings:
- Early deliveries received an average review score of 4.29.
- Late deliveries received an average review score of 2.57.
- Negative reviews (1–2 stars) represented 54.03% of reviews associated with late deliveries, compared with 9.23% for early deliveries.

### 13.5 Dashboard Interactivity

The dashboard includes slicers for year, customer state, product category, and payment method, depending on the page. These filters allow users to investigate business performance from different perspectives.

### 13.6 Dashboard Conclusion

The dashboard identifies strong overall delivery performance and high customer satisfaction, while highlighting opportunities to improve customer retention and reduce late deliveries. Product and regional analysis also helps identify important revenue-generating categories, sellers, and markets.
