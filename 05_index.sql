--Index: One open loan per copy

--Run before and after the index to confrim the changes
EXPLAIN SELECT * FROM loan WHERE CopyID = 1 AND Return_Date IS NULL;

--Adds the index
CREATE UNIQUE INDEX idx_loan_open_copy
ON Loan (CopyID)
WHERE Return_Date IS NULL;