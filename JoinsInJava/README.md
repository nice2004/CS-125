# SQL JOINs in Java: A Motivational Assignment

## Introduction

This assignment is designed to demonstrate the complexity and effort required to perform SQL JOIN operations in an imperative programming language like Java. By implementing this assignment, you will gain a deeper appreciation for the power and efficiency of SQL database management systems for data processing tasks.

## Problem Description

You are given a dataset representing a retail store's sales information, consisting of:

1. **Customers**: People who make purchases at the store
2. **Receipts**: Records of purchases made by customers
3. **LineItems**: Individual products on a receipt
4. **Products**: Items that can be purchased

Your task is to analyze this data to find:
1. The 25 most popular products (products purchased by the most unique customers)
2. The 25 customers with the most varied purchases (customers who bought the most unique products)

In a relational database, this would be a straightforward SQL query using JOINs. However, in this assignment, you will implement this analysis using Java collections and loops to understand the complexity involved.

## Data Model

The data is represented by the following classes:

- **Customer**: Represents a customer with an ID, first name, and last name
- **Receipt**: Represents a purchase transaction with an ID and a reference to the customer who made the purchase
- **LineItem**: Represents a product on a receipt with a reference to the receipt ID and product ID
- **Product**: Represents a product with an ID, kind, and flavor

## Your Task

Complete the implementation in `PopularityAnalyzer.java` by filling in the code between the `/* === EDIT BELOW === */` 
and `/* === EDIT ABOVE === */` markers. You need to:

1. Implement the `ProductPopularity` class:
   - Add appropriate instance variables
   - Implement the constructor to initialize your instance variables
   - Implement the `compareTo` method to sort products by popularity (most popular first)

2. Implement the `PurchaseDiversity` class:
   - Add appropriate instance variables
   - Implement the constructor to initialize your instance variables
   - Implement the `compareTo` method to sort customers by purchase diversity (most diverse first)

3. Implement the `printResults` method:
   - Print the 25 most popular products with their customer counts
   - Print the 25 customers with the most varied purchases with their product counts

4. Implement the `analyzeSales` method:
   - Create a map from receipt IDs to customer IDs
   - Create maps for product popularity and customer purchase diversity
   - Process line items to build the relationships between products and customers
   - Sort the results
   - Print the results using the `printResults` method


## Input Format

The program reads input from standard input in the following format:
```
<seed>
<numCustomers> <maxReceiptsPerCustomer> <maxItemsPerReceipt> <numProducts>
```

For example:
```
1
1000 20 20 200
```

This creates a dataset with:
- Random seed: 1
- 1000 customers
- Up to 20 receipts per customer
- Up to 20 items per receipt
- 200 different products

## Output Format

The program outputs:
1. The 25 most popular products with their customer counts
2. The 25 customers with the most varied purchases with their product counts
3. Performance metrics (execution time)

Example output:
```
25 most popular products:
    Prd18 377
    Prd90 375
   Prd131 372
   ...

25 most varied buyers:
256687340 143
501959397 142
451163232 139
   ...

Your code took: 121ms
Everything took: 175ms
```

## Testing

Two test cases are provided:
1. `small.txt`: A smaller dataset with 1,000 customers and 200 products
2. `big.txt`: A larger dataset with 10,000 customers and 500 products

You can run the program with these test cases using:
```
java PopularityAnalyzer < small.txt
java PopularityAnalyzer < big.txt
```

Compare your output with the provided expected outputs in `small.inst.out.txt` and `big.inst.out.txt`.

## Performance Requirement
The sample output files, `small.inst.out.txt` and `big.inst.out.txt`, include the runtime metrics for your instructor's 
solutions. Given that you are running your solution in a relatively modern machine, your solution's runtimes CANNOT be 
orders of magnitude slower than the instructor's. 

**If you're unsure of solution's performance, please ask your instructor to execute your solution on his machine.**



## Why This Matters

This assignment demonstrates why SQL databases are essential for data analysis tasks. The operations you're implementing manually in Java would be a single SQL query in a database system:

```sql
-- Most popular products
SELECT p.id, COUNT(DISTINCT c.id) as customer_count
FROM products p
JOIN line_items li ON p.id = li.product_id
JOIN receipts r ON li.receipt_id = r.id
JOIN customers c ON r.customer_id = c.id
GROUP BY p.id
ORDER BY customer_count DESC, p.id
LIMIT 25;

-- Customers with most varied purchases
SELECT c.id, COUNT(DISTINCT p.id) as product_count
FROM customers c
JOIN receipts r ON c.id = r.customer_id
JOIN line_items li ON r.id = li.receipt_id
JOIN products p ON li.product_id = p.id
GROUP BY c.id
ORDER BY product_count DESC, c.id
LIMIT 25;
```

After completing this assignment, you'll have a better understanding of the power and efficiency of SQL for data processing tasks.
