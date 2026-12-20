-- LIMPEZA TABELA ALUNOS
-- Tratamento: espaços, maiusculas e minusculas

SELECT *
FROM stg_alunos

SELECT nome, turma, status
FROM stg_alunos

-- Verificando se há espaços vazios
SELECT nome, turma, status, 
	LENGTH(nome) as qtd_nome, 
	LENGTH(turma) AS qtd_turma,
	LENGTH(status) AS qtd_status
FROM stg_alunos

SELECT TRIM(nome), TRIM(turma), LENGTH(TRIM(nome)) as qtd_nome, LENGTH(TRIM(turma)) as qtd_turma
FROM stg_alunos

-- Limpando espaços vazios e padronizando texto
UPDATE stg_alunos
SET nome = INITCAP(TRIM(nome))

UPDATE stg_alunos
SET turma = INITCAP(TRIM(turma))

UPDATE stg_alunos
SET status = INITCAP(TRIM(status))

-- Trantando e investigando alunos que estão com status null
SELECT status, data_cancelamento, data_matricula
FROM stg_alunos

UPDATE stg_alunos
SET status = 'Ativo'
WHERE status IS NULL

-- Tratando alunos que estão com data de cancelamento e ainda estão ativos
SELECT nome, status, data_cancelamento
FROM stg_alunos
WHERE data_cancelamento IS NOT NULL AND status = 'Ativo'

UPDATE stg_alunos
SET status = 'Cancelado'
WHERE data_cancelamento IS NOT NULL AND status = 'Ativo'







