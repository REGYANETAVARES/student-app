-- ─────────────────────────────────────────────────────
-- Script de inicialização do banco de dados
-- Executado automaticamente na PRIMEIRA vez que o
-- container do PostgreSQL é iniciado com volume vazio.
-- ─────────────────────────────────────────────────────

-- Tabela de alunos
CREATE TABLE IF NOT EXISTS students (
    id      BIGSERIAL    PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    city    VARCHAR(100) NOT NULL,
    state   VARCHAR(100) NOT NULL,
    email   VARCHAR(150) NOT NULL UNIQUE,
    phone   VARCHAR(20)  NOT NULL
);

-- Dados de exemplo (alunos iniciais)
INSERT INTO students (name, address, city, state, email, phone) VALUES
    ('John Doe',      'Example Address',   'Example City',  'Example State', 'john@example.com',  '9009009009'),
    ('Maria Silva',   'Rua das Flores, 10','Goiânia',       'GO',            'maria@xyz.edu.br',  '(62) 99999-1111'),
    ('João Souza',    'Av. Brasil, 200',   'Morrinhos',     'GO',            'joao@xyz.edu.br',   '(64) 98888-2222'),
    ('Ana Oliveira',  'Rua Central, 50',   'Belo Horizonte','MG',            'ana@xyz.edu.br',    '(31) 97777-3333'),
    ('Carlos Lima',   'Rua Nova, 300',     'São Paulo',     'SP',            'carlos@xyz.edu.br', '(11) 96666-4444')
ON CONFLICT (email) DO NOTHING;
