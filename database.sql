CREATE DATABASE escola;
USE escola;

-- Tabela de usuários para autenticação
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL
);

-- Tabela de alunos
CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    rua VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    telefone VARCHAR(20)
);

-- Tabela de professores
CREATE TABLE professores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    rua VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado VARCHAR(2),
    telefone VARCHAR(20)
);

-- Tabela de disciplinas
CREATE TABLE disciplinas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    horario VARCHAR(50),
    professor_id INT,
    FOREIGN KEY (professor_id) REFERENCES professores(id)
);

-- Tabela de matrículas
CREATE TABLE matriculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT,
    disciplina_id INT,
    nota1 DECIMAL(4,2),
    nota2 DECIMAL(4,2),
    nota3 DECIMAL(4,2),
    nota4 DECIMAL(4,2),
    FOREIGN KEY (aluno_id) REFERENCES alunos(id),
    FOREIGN KEY (disciplina_id) REFERENCES disciplinas(id)
);

-- Inserir dados de exemplo
INSERT INTO usuarios (username, password_hash) VALUES 
('admin', MD5('admin123')),
('user', MD5('user123'));

-- Alunos
INSERT INTO alunos (nome, rua, numero, bairro, cidade, estado, telefone) VALUES 
('João Silva', 'Rua A', '123', 'Centro', 'São Paulo', 'SP', '(11) 9999-1111'),
('Maria Santos', 'Rua B', '456', 'Jardim', 'Rio de Janeiro', 'RJ', '(21) 9999-2222');

-- Professores
INSERT INTO professores (nome, rua, numero, bairro, cidade, estado, telefone) VALUES 
('Prof. Carlos Lima', 'Rua X', '100', 'Centro', 'São Paulo', 'SP', '(11) 8888-1111'),
('Profa. Ana Costa', 'Rua Y', '200', 'Jardim', 'Rio de Janeiro', 'RJ', '(21) 8888-2222');

-- Disciplinas
INSERT INTO disciplinas (nome, horario, professor_id) VALUES 
('Matemática', '08:00-10:00', 1),
('Português', '10:00-12:00', 2);

-- Matrículas
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(1, 1, 8.5, 7.0, 9.0, 8.0),
(1, 2, 7.0, 6.5, 8.0, 7.5),
(2, 1, 9.0, 8.5, 9.5, 8.0);

-- Inserir 5 novos alunos
INSERT INTO alunos (nome, rua, numero, bairro, cidade, estado, telefone) VALUES 
('Ana Carolina Oliveira', 'Rua das Flores', '234', 'Jardim Primavera', 'São Paulo', 'SP', '(11) 98877-6655'),
('Bruno Mendes Santos', 'Avenida Central', '567', 'Centro', 'Rio de Janeiro', 'RJ', '(21) 97766-5544'),
('Carla Silva Rodrigues', 'Rua dos Pinheiros', '890', 'Alto da Serra', 'Belo Horizonte', 'MG', '(31) 96655-4433'),
('Daniel Costa Pereira', 'Travessa das Palmeiras', '123', 'Vila Nova', 'Porto Alegre', 'RS', '(51) 95544-3322'),
('Eduarda Lima Almeida', 'Rua das Acácias', '456', 'Boa Vista', 'Salvador', 'BA', '(71) 94433-2211');

-- Inserir 2 novos professores
INSERT INTO professores (nome, rua, numero, bairro, cidade, estado, telefone) VALUES 
('Prof. Roberto Fernandes', 'Avenida Paulista', '1001', 'Cerqueira César', 'São Paulo', 'SP', '(11) 95566-7788'),
('Profa. Mariana Santos', 'Rua do Catete', '200', 'Catete', 'Rio de Janeiro', 'RJ', '(21) 94455-6677');

-- Inserir 3 novas disciplinas
INSERT INTO disciplinas (nome, horario, professor_id) VALUES 
('Física', '13:00-15:00', 3),  -- Ministrada pelo Prof. Roberto Fernandes (ID 3)
('Química', '15:00-17:00', 3), -- Ministrada pelo Prof. Roberto Fernandes (ID 3)
('História', '19:00-21:00', 4); -- Ministrada pela Profa. Mariana Santos (ID 4)

-- Inserir matrículas para os novos alunos nas novas disciplinas
-- Ana Carolina Oliveira (ID 3) - Matriculada em Física e Química
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(3, 3, 8.5, 9.0, 8.0, 9.5),   -- Física
(3, 4, 7.5, 8.0, 8.5, 9.0);   -- Química

-- Bruno Mendes Santos (ID 4) - Matriculada em Física e História
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(4, 3, 6.5, 7.0, 8.0, 7.5),   -- Física
(4, 5, 9.0, 8.5, 9.5, 8.0);   -- História

-- Carla Silva Rodrigues (ID 5) - Matriculada em Química e História
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(5, 4, 8.0, 7.5, 8.5, 7.0),   -- Química
(5, 5, 7.0, 7.5, 8.0, 8.5);   -- História

-- Daniel Costa Pereira (ID 6) - Matriculada em Física, Química e História
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(6, 3, 5.5, 6.0, 7.0, 6.5),   -- Física
(6, 4, 6.0, 6.5, 7.0, 7.5),   -- Química
(6, 5, 8.5, 9.0, 8.0, 8.5);   -- História

-- Eduarda Lima Almeida (ID 7) - Matriculada em Química e História
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(7, 4, 9.5, 9.0, 8.5, 10.0),  -- Química
(7, 5, 8.0, 8.5, 9.0, 8.5);   -- História

-- Adicionar também matrículas dos alunos existentes nas novas disciplinas
-- João Silva (ID 1) - Matriculado em História
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(1, 5, 7.0, 7.5, 8.0, 8.5);   -- História

-- Maria Santos (ID 2) - Matriculada em Química
INSERT INTO matriculas (aluno_id, disciplina_id, nota1, nota2, nota3, nota4) VALUES 
(2, 4, 8.5, 8.0, 9.0, 8.5);   -- Química


