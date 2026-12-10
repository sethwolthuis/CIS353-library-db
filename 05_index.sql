CREATE UNIQUE INDEX idx_loan_open_copy
ON Loan (CopyID)
WHERE Return_Date IS NULL;

