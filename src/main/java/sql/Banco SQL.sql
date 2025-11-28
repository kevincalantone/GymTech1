/*DROP DATABASE IF EXISTS gymdb;
CREATE DATABASE gymdb;
USE gymdb;

-- PLANOS
CREATE TABLE planos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    descricao TEXT
);

-- USUARIOS
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    plano_id INT NULL,
    FOREIGN KEY (plano_id) REFERENCES planos(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ACADEMIAS
CREATE TABLE academias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    telefone VARCHAR(30),
    descricao TEXT
);

-- ATIVIDADES
CREATE TABLE atividades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    duracao VARCHAR(50) NOT NULL,
    academia_id INT NOT NULL,
    FOREIGN KEY (academia_id) REFERENCES academias(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- AGENDAMENTOS
CREATE TABLE agendamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    atividade_id INT NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (atividade_id) REFERENCES atividades(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO planos (nome, valor, descricao) VALUES 
('Plano Padrão', 59.90, 'Acesso básico à academia.'),
('Plano Médio', 99.90, 'Acesso a aulas em grupo.'),
('Plano Plus', 149.90, 'Acesso total e acompanhamento personalizado.') 
/*