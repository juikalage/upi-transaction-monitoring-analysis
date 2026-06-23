-- Success vs Failure Analysis

SELECT 
    status,
    COUNT(*) AS total_transactions
FROM upi_transactions
GROUP BY status;

-- Failure Reason Analysis

SELECT 
    failure_reason,
    COUNT(*) AS total_failures
FROM upi_transactions
WHERE status = 'FAILED'
GROUP BY failure_reason;

-- Bank-wise Failure Monitoring

SELECT 
    bank,
    COUNT(*) AS failed_transactions
FROM upi_transactions
WHERE status = 'FAILED'
GROUP BY bank
ORDER BY failed_transactions DESC;

-- SLA Breach / Slow Transaction Detection

SELECT *
FROM upi_transactions
WHERE response_time > 5;  