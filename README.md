# UPI Transaction Monitoring & Failure Analysis

## Overview
This project simulates a fintech transaction monitoring system used to analyse UPI transaction performance, transaction failures, SLA breaches, and operational trends.

The project focuses on SQL-based transaction analysis and operational monitoring workflows commonly used in digital payment systems.

---

## Objectives
- Monitor transaction success and failure rates
- Identify transaction failure reasons
- Analyse bank-wise operational issues
- Detect SLA breaches and slow responses
- Build operational monitoring workflows

---

## Tools Used
- MySQL
- SQL
- Power BI
- GitHub

---

## Key Analysis
- Success vs Failure Monitoring
- Failure Reason Analysis
- Bank-wise Failure Tracking
- SLA Breach Detection
- Slow Transaction Monitoring

---

## Sample Query

```sql
SELECT 
    bank,
    COUNT(*) AS failed_transactions
FROM upi_transactions
WHERE status = 'FAILED'
GROUP BY bank
ORDER BY failed_transactions DESC;
```

---

## Business Impact
This project demonstrates how SQL and operational analytics can be used to monitor fintech payment systems, detect transaction bottlenecks, and improve operational visibility.