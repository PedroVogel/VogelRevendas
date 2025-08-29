CREATE DATABASE VogelRevendas;

CREATE TABLE instrumentos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL CHECK (preco >= 0),
    usado BOOLEAN DEFAULT TRUE
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    data_cadastro DATE DEFAULT CURRENT_DATE
);

CREATE TABLE fornecedores (
    id SERIAL PRIMARY KEY,
    nome_empresa VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    contato VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE vendas (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(id),
    data_venda DATE DEFAULT CURRENT_DATE,
    valor_total DECIMAL(10,2) CHECK (valor_total >= 0),
    forma_pagamento VARCHAR(50) NOT NULL
);

CREATE TABLE pagamentos (
    id SERIAL PRIMARY KEY,
    venda_id INT REFERENCES vendas(id),
    data_pagamento DATE DEFAULT CURRENT_DATE,
    valor_pago DECIMAL(10,2) NOT NULL,
    status_pagamento VARCHAR(30) CHECK (status_pagamento IN ('PAGO', 'PENDENTE', 'CANCELADO'))
);

CREATE TABLE instrumentos_vendas (
    instrumento_id INT REFERENCES instrumentos(id),
    venda_id INT REFERENCES vendas(id),
    PRIMARY KEY (instrumento_id, venda_id)
);

CREATE VIEW vw_vendas_detalhadas AS
SELECT 
    v.id AS venda_id,
    c.nome AS cliente,
    i.nome AS instrumento,
    i.tipo,
    i.marca,
    v.data_venda,
    v.valor_total,
    v.forma_pagamento
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN instrumentos_vendas iv ON v.id = iv.venda_id
JOIN instrumentos i ON iv.instrumento_id = i.id;

CREATE VIEW vw_pagamentos_status AS
SELECT 
    p.id AS pagamento_id,
    c.nome AS cliente,
    v.data_venda,
    p.data_pagamento,
    p.valor_pago,
    p.status_pagamento
FROM pagamentos p
JOIN vendas v ON p.venda_id = v.id
JOIN clientes c ON v.cliente_id = c.id;

INSERT INTO instrumentos (nome, tipo, marca, preco, usado) VALUES
('Violão Yamaha', 'Cordas', 'Yamaha', 1200.00, TRUE),
('Guitarra Fender Stratocaster', 'Cordas', 'Fender', 3500.00, TRUE),
('Bateria Pearl Export', 'Percussão', 'Pearl', 5000.00, FALSE),
('Teclado Roland XPS-10', 'Teclas', 'Roland', 2800.00, TRUE),
('Microfone Shure SM58', 'Áudio', 'Shure', 600.00, FALSE),
('Caixa Acústica JBL', 'Som', 'JBL', 1500.00, FALSE),
('Baixo Tagima', 'Cordas', 'Tagima', 2200.00, TRUE),
('Cajón FSA', 'Percussão', 'FSA', 900.00, FALSE),
('Pedal BOSS DS-1', 'Acessórios', 'BOSS', 450.00, TRUE),
('Ukulele Kalani', 'Cordas', 'Kalani', 300.00, TRUE);

SELECT * FROM vw_vendas_detalhadas;
SELECT * FROM vw_pagamentos_status;

SELECT * FROM instrumentos
WHERE marca LIKE '%Yamaha%';

EXPLAIN SELECT * FROM instrumentos
WHERE marca LIKE '%Yamaha%';


CREATE INDEX idx_instrumentos_marca ON instrumentos(marca);

EXPLAIN SELECT * FROM instrumentos
WHERE marca LIKE '%Yamaha%';

ALTER TABLE clientes
ALTER COLUMN nome TYPE INT USING nome::INT;

ALTER TABLE clientes
ALTER COLUMN id TYPE VARCHAR USING id::VARCHAR;


CREATE USER joao WITH PASSWORD 'senhaSegura123';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO joao;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO joao;

CREATE USER maria WITH PASSWORD 'senhaSegura456';

GRANT SELECT ON instrumentos TO maria;

SELECT * FROM instrumentos;  

SELECT * FROM clientes;      

INSERT INTO instrumentos (...) VALUES (...); 

SELECT c.nome, v.id, v.data_venda
FROM clientes c
INNER JOIN vendas v ON c.id = v.cliente_id;

SELECT c.nome, v.id, v.data_venda
FROM clientes c
LEFT JOIN vendas v ON c.id = v.cliente_id;

SELECT c.nome, v.id, v.data_venda
FROM clientes c
RIGHT JOIN vendas v ON c.id = v.cliente_id;

SELECT v.id, p.valor_pago
FROM vendas v
INNER JOIN pagamentos p ON v.id = p.venda_id;

SELECT v.id, p.valor_pago
FROM vendas v
LEFT JOIN pagamentos p ON v.id = p.venda_id;

SELECT v.id, p.valor_pago
FROM vendas v
RIGHT JOIN pagamentos p ON v.id = p.venda_id;

SELECT v.id, i.nome
FROM vendas v
INNER JOIN instrumentos_vendas iv ON v.id = iv.venda_id
INNER JOIN instrumentos i ON i.id = iv.instrumento_id;

SELECT v.id, i.nome
FROM vendas v
LEFT JOIN instrumentos_vendas iv ON v.id = iv.venda_id
LEFT JOIN instrumentos i ON i.id = iv.instrumento_id;

SELECT v.id, i.nome
FROM vendas v
RIGHT JOIN instrumentos_vendas iv ON v.id = iv.venda_id
RIGHT JOIN instrumentos i ON i.id = iv.instrumento_id;

SELECT c.nome, p.valor_pago
FROM clientes c
INNER JOIN vendas v ON c.id = v.cliente_id
INNER JOIN pagamentos p ON v.id = p.venda_id;

SELECT c.nome, p.valor_pago
FROM clientes c
LEFT JOIN vendas v ON c.id = v.cliente_id
LEFT JOIN pagamentos p ON v.id = p.venda_id;

SELECT c.nome, p.valor_pago
FROM clientes c
RIGHT JOIN vendas v ON c.id = v.cliente_id
RIGHT JOIN pagamentos p ON v.id = p.venda_id;

UPDATE clientes
SET telefone = NULL
WHERE id IN (1, 2, 3);

