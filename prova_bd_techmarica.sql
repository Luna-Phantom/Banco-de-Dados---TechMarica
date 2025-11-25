-- Engenharia de Software(Quarto Período)
-- Prova Banco de Dados Relacionais: Sistema de controle - TechMaricá
-- Aluno: Rafael Luna Rodrigues(202413771)

-- 1. Criação do Banco
DROP DATABASE IF EXISTS techmarica;
CREATE DATABASE techmarica;
USE techmarica;

-- 2. Criação de Tabelas
CREATE TABLE produtos (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    responsavel_tecnico VARCHAR(100) NOT NULL,
    custo DECIMAL(10,2) NOT NULL,
    data_criacao DATE NOT NULL
);

CREATE TABLE funcionarios (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    area VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'ATIVO'
);

CREATE TABLE maquinas (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    setor VARCHAR(50) NOT NULL
);

CREATE TABLE ordens_producao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    id_funcionario INT NOT NULL,
    id_maquina INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_conclusao DATE,
    status VARCHAR(20) DEFAULT 'EM PRODUCAO',
    FOREIGN KEY (id_produto) REFERENCES produtos(id),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id),
    FOREIGN KEY (id_maquina) REFERENCES maquinas(id)
);

-- 3. Inserindo dados

INSERT INTO produtos VALUES
(1, 'Sensor Térmico X1', 'Carlos Mendes', 120.50, '2021-05-10'),
(2, 'Placa Controladora', 'Ana Ribeiro', 340.00, '2020-09-18'),
(3, 'Módulo WiFi', 'Carlos Mendes', 89.90, '2022-02-12'),
(4, 'Sensor de Presença', 'João Alberto', 150.00, '2019-11-05'),
(5, 'Fonte 12V Industrial', 'Ana Ribeiro', 75.00, '2021-03-21');

INSERT INTO funcionarios VALUES
(1, 'Marcos Estrela', 'Produção', 'ATIVO'),
(2, 'Rafael Luna', 'Qualidade', 'ATIVO'),
(3, 'Ricardo Galvão', 'Produção', 'INATIVO'),
(4, 'Márcio Garrido', 'Logística', 'ATIVO'),
(5, 'Eduardo Rodrigues', 'Produção', 'ATIVO');

INSERT INTO maquinas VALUES
(1, 'Injetora', 'Molde'),
(2, 'Forno Industrial', 'Aquecimento'),
(3, 'Montadora', 'Linha Final');

-- Inserindo Ordens de Produção Iniciais
INSERT INTO ordens_producao (id, id_produto, id_funcionario, id_maquina, data_inicio, data_conclusao, status) VALUES
(1, 1, 1, 3, '2024-05-01', NULL, 'EM PRODUCAO'),
(2, 2, 5, 1, '2024-05-03', '2024-05-06', 'FINALIZADA'),
(3, 3, 2, 3, '2024-05-05', NULL, 'EM PRODUCAO'),
(4, 4, 1, 2, '2024-05-07', '2024-05-10', 'FINALIZADA'),
(5, 5, 4, 1, '2024-05-08', NULL, 'EM PRODUCAO');

-- 4. CONSULTAS AVANÇADAS (SELECT, JOINS, FUNÇÕES)

-- Listagem completa das ordens com detalhes
SELECT o.id, p.nome AS produto, m.nome AS maquina, f.nome AS funcionario, o.data_inicio, o.data_conclusao, o.status
FROM ordens_producao o
JOIN produtos p ON p.id = o.id_produto
JOIN maquinas m ON m.id = o.id_maquina
JOIN funcionarios f ON f.id = o.id_funcionario;

-- Filtragem de funcionários inativos
SELECT * FROM funcionarios
WHERE status = 'INATIVO';

-- Contagem total de produtos por responsável técnico
SELECT responsavel_tecnico, COUNT(*) AS total_produtos
FROM produtos
GROUP BY responsavel_tecnico;

-- Seleção de produtos onde nome começa com 'S'
SELECT * FROM produtos
WHERE nome LIKE 'S%';

-- Cálculo da idade do produto em anos
SELECT nome, (YEAR(CURDATE()) - YEAR(data_criacao)) AS idade_anos
FROM produtos;

-- 5. VIEWS

CREATE VIEW vw_producao AS
SELECT o.id AS id_ordem, p.nome AS produto, m.nome AS maquina, f.nome AS funcionario, o.data_inicio, o.data_conclusao, o.status
FROM ordens_producao o
JOIN produtos p ON p.id = o.id_produto
JOIN maquinas m ON m.id = o.id_maquina
JOIN funcionarios f ON f.id = o.id_funcionario;

SELECT * FROM vw_producao;

-- 6. STORED PROCEDURE

DELIMITER $$

-- Procedure para registrar nova ordem automaticamente
CREATE PROCEDURE nova_ordem (
    IN produto INT,
    IN funcionario INT,
    IN maquina INT
)
BEGIN
    INSERT INTO ordens_producao 
    (id_produto, id_funcionario, id_maquina, data_inicio, status)
    VALUES 
    (produto, funcionario, maquina, CURDATE(), 'EM PRODUCAO');
    
    SELECT 'Ordem de produção registrada com sucesso!' AS Mensagem;
END $$

DELIMITER ;

-- Teste da Procedure
CALL nova_ordem(1, 1, 2);
SELECT * FROM ordens_producao;

-- 7. TRIGGER

DELIMITER $$

-- Trigger para finalizar status automaticamente ao inserir data de conclusão
CREATE TRIGGER tg_finaliza
BEFORE UPDATE ON ordens_producao
FOR EACH ROW
BEGIN
    -- Se a data de conclusão foi preenchida agora, muda status para FINALIZADA
    IF NEW.data_conclusao IS NOT NULL AND OLD.data_conclusao IS NULL THEN
        SET NEW.status = 'FINALIZADA';
    END IF;
END $$

DELIMITER ;

-- Teste do Trigger
UPDATE ordens_producao 
SET data_conclusao = CURDATE() 
WHERE id = 3;

-- Verificação final para ver se o status mudou
SELECT * FROM ordens_producao;

-- EXTRA: Ranking de produtos por custo
SELECT nome, responsavel_tecnico, custo 
FROM produtos
ORDER BY custo DESC;