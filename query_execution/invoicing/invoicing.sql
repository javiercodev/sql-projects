DROP DATABASE IF EXISTS invoicing;

CREATE DATABASE IF NOT EXISTS invoicing
	CHARACTER SET utf8mb4
	COLLATE utf8mb4_unicode_ci;

USE invoicing;

CREATE TABLE invoice (
    id 		INT PRIMARY KEY,
    date	DATE NOT NULL,
    client VARCHAR(60) NOT NULL
);

CREATE TABLE line_num (
    id_invoice 	INT,
    line_num 	INT,
    product 	VARCHAR(60) 	NOT NULL,
    quantity 	INT 			NOT NULL,
    unit_price 	DECIMAL(10,2)	NOT NULL,
    
    PRIMARY KEY (id_invoice, line_num),
    FOREIGN KEY (id_invoice)
        REFERENCES invoice(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO invoice VALUES
(1001, '2026-11-01', 'Juan'),
(1002, '2026-11-02', 'Maria'),
(1003, '2026-11-03', 'Pedro');

INSERT INTO line_num VALUES
(1001, 1, 'Teclado', 2, 35.00),
(1001, 2, 'Raton', 3, 20.00),
(1001, 3, 'Monitor', 1, 180.00),
(1002, 1, 'Portatil', 2, 750.00),
(1002, 2, 'Webcam', 1, 48.00),
(1003, 1, 'Impresora', 1, 210.00);

SELECT	inv.id, inv.date, inv.client,
		lin.line_num, lin.product, lin.quantity, lin.unit_price
FROM invoice AS inv
LEFT JOIN line_num AS lin ON inv.id = lin.id_invoice;

SELECT id_invoice, line_num, product, quantity, unit_price
FROM line_num
WHERE id_invoice = 1001;

SELECT id_invoice, line_num, product, quantity * unit_price AS amount
FROM line_num;

SELECT	inv.id, inv.date, inv.client,
		SUM(lin.quantity * lin.unit_price) AS total
FROM invoice AS inv
JOIN line_num AS lin ON inv.id = lin.id_invoice
GROUP BY inv.id, inv.date, inv.client;

SELECT	inv.id, inv.date, inv.client,
		SUM(lin.quantity * lin.unit_price) AS total
FROM invoice AS inv
JOIN line_num AS lin ON inv.id = lin.id_invoice
GROUP BY inv.id, inv.date, inv.client
HAVING total > 200;