create database b5;
use b5;

/*
	3 Rủi ro có thể gặp: 
		+ Nhập số tiền âm -> Làm sai lệch giao dịch, có thể gian lận tiền
        + Số dư trong ví âm -> Có thể thất thoát tiền của ngân hàng
        + Giao dịch không tồn tại ví -> Thất thoát tiền 
*/

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY
);

CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY,
    CustomerID INT NOT NULL UNIQUE, -- mỗi khách 1 ví
    
    Balance DECIMAL(12,2) NOT NULL DEFAULT (0) CHECK (Balance >= 0), 
    
    FOREIGN KEY (CustomerID)
    REFERENCES CUSTOMERS(CustomerID)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY,
    
    WalletID INT NOT NULL,
    
    Type VARCHAR(20) NOT NULL 
        CHECK (Type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    Status VARCHAR(20) DEFAULT 'PENDING' CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED')),
    
    FOREIGN KEY (WalletID)
    REFERENCES WALLETS(WalletID)
);