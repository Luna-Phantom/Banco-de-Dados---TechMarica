# Sistema de Controle de Produção - TechMaricá 🏭

**Curso:** Engenharia de Software (4º Período)
**Aluno:** Rafael Luna Rodrigues
**Matrícula:** 202413771

## 📋 Sobre o Projeto
Este projeto consiste na modelagem e implementação de um banco de dados para a **TechMaricá Indústria Eletrônica S.A.**. O objetivo é controlar operações de produção, incluindo rastreamento de produtos, funcionários, máquinas e ordens de produção.

## 🛠️ Tecnologias Utilizadas
* MySQL / SQL
* Workbench

## 🚀 Funcionalidades Implementadas
O script `prova_bd_techmarica.sql` demonstra domínio técnico nos seguintes tópicos:

* **DDL (Definição de Dados):** Criação de tabelas com chaves primárias (PK), estrangeiras (FK) e constraints (`NOT NULL`, `DEFAULT`).
* **DML (Manipulação de Dados):** Inserção (`INSERT`) e atualização (`UPDATE`) de registros.
* **SELECT Completo:** Consultas com projeção, filtros (`WHERE`) e ordenação (`ORDER BY`).
* **JOINS:** Relacionamento entre 4 tabelas simultâneas (Produtos, Funcionários, Máquinas e Ordens).
* **Funções SQL:** Uso de funções de texto (`LIKE`), de data (`YEAR`, `CURDATE`) e agregação (`COUNT`, `GROUP BY`).
* **Views:** Criação de visão (`vw_producao`) para consolidação de dados gerenciais.
* **Stored Procedures:** Procedimento `nova_ordem` para automação de inserção com retorno de feedback.
* **Triggers:** Gatilho `tg_finaliza` para automação de regras de negócio (alteração de status).

## 📂 Como executar
Basta importar o arquivo `.sql` no seu SGBD (MySQL Workbench, etc) e executar o script completo.
