-- Visualizar Lista de Venda Diaria		
SELECT * FROM VENDAS v 
WHERE DATA_VENDA >= DATE(SYSDATE())

-- Cadastro de Clientes		
INSERT INTO CLIENTES (NOME_CLIENTE, SEXO, RUA, BAIRRO, NUMERO, DATA_NASCIMENTO, CEP_FK)
VALUES('Pedro Ferreira', 'Masculino', 'Rua Mil Oitavas', 'Bairro Bela Vista', 175, '1995-04-15', 59040847)

-- Visualizar Cadastro de Clientes		
SELECT * FROM CLIENTES

-- Atualizar Preço Produtos		
UPDATE PRODUTOS
SET NOME_PRODUTO = 'Calça exército', VALOR = 200
WHERE ID_PRODUTO = 2048

-- Editar cadastro de funcionários
UPDATE FUNCIONARIOS 
SET NOME_FUNCIONARIO  = 'Thiago Jorge'
WHERE NOME_FUNCIONARIO = 'Carlos Almeida'

-- Selecione os clietes pelo cep e depois as vendas feitas para esses clientes		
SELECT *
FROM VENDAS
WHERE ID_CLIENTE_FK IN (
    SELECT ID_CLIENTE
    FROM CLIENTES
    WHERE CEP_FK = 31018705
)

-- Visualizar Lista Produtos		
SELECT * FROM PRODUTOS p
-- Visualizar itens de vendas		
Select * from ITENS_SAIDA is2 
where ID_ITENS_SAIDA = 49

-- Visualizar valores recebidos por modalidade		
select A.Nome as 'Modalidade',
SUM(B.VALOR) as 'Vendido',
SUM(B.VALOR_PAGO) as 'Recebido'
from MODALIDADE A inner join ARECEBER B on (A.ID_MODALIDADE = B.ID_MODALIDADE)
GROUP by A.NOME 

-- Cadastro de localidade		
INSERT INTO LOCALIDADES (LOCALIDADE_CEP, LOCALIDADE_NOME, LOCALIDADE_IBGE)
VALUES ('01001001', 'São Paulo', '3550308')VALUES ('01001-001', 'São Paulo', '3550308')

-- Cadastro De Funcionarios		
INSERT into FUNCIONARIOS (NOME_FUNCIONARIO,RUA,NUMERO,BAIRRO,CEP_FK) VALUES('Luiz','Rua P','158','Santa Cecilia',30340257)


-- Visualizar Lista de Venda por Forma De Pagamento		
SELECT v.*, a.VALOR, m.NOME as PAGAMENTO FROM VENDAS v 
JOIN ARECEBER a ON v.ID_VENDAS = a.ID_VENDA
JOIN MODALIDADE m ON m.ID_MODALIDADE = a.ID_MODALIDADE 

-- Exclusão De Funcionarios		
Delete from FUNCIONARIOS
where ID_FUNCIONARIO = '24'

-- Visualizar lista de produtos mais vendidos		
SELECT P.NOME_PRODUTO AS Produto, SUM(ISD.QUANTIDADE) AS Total_Vendido
FROM ITENS_SAIDA ISD
JOIN PRODUTOS P ON ISD.ID_PRODUTO_FK = P.ID_PRODUTO
GROUP BY P.NOME_PRODUTO 
ORDER BY Total_Vendido DESC;

-- Exclusao de localidades		
DELETE FROM LOCALIDADES
WHERE LOCALIDADE_CEP = 29042721

-- Visualizar historico de compra do cliente		
SELECT V.DATA_VENDA, V.VALOR_LIQUIDO, V.ID_VENDAS, C.NOME_CLIENTE , C.ID_CLIENTE
FROM VENDAS V
JOIN CLIENTES C ON V.ID_CLIENTE_FK = C.ID_CLIENTE
WHERE C.ID_CLIENTE = 3

-- Cadastro De Modalidade		
INSERT INTO MODALIDADE (NOME, A_PRAZO, PRAZO_VENCIMENTO)
VALUES ('credito', 'sim', 10);

-- Exclusão De Modalidade		
DELETE FROM MODALIDADE
WHERE ID_MODALIDADE = 1;

-- Visualizar total de itens vendidos por funcionário		
SELECT F.NOME_FUNCIONARIO AS Funcionario, SUM(ISD.QUANTIDADE) AS Total_Itens_Vendidos
FROM ITENS_SAIDA ISD
JOIN VENDAS V ON ISD.ID_VENDA = V.ID_VENDAS
JOIN FUNCIONARIOS F ON V.ID_FUNCIONARIO_FK = F.ID_FUNCIONARIO
GROUP BY F.NOME_FUNCIONARIO 
ORDER BY Total_Itens_Vendidos DESC;

-- Visualizar venda total por funcionário		
select NOME_FUNCIONARIO as 'Nome',
SUM(A.VALOR_BRUTO) as 'Total'
from VENDAS A inner join FUNCIONARIOS B on (B.ID_FUNCIONARIO = A.ID_FUNCIONARIO_FK)
LEFT join ARECEBER C on (C.ID_VENDA = A.ID_VENDAS)
GROUP BY B.NOME_FUNCIONARIO
ORDER by B.NOME_FUNCIONARIO asc   


-- Exclusão no Cadastro de Clientes		
Delete from CLIENTES 
where Id_cliente = 20

-- Visualizar Lista de Venda		
SELECT * FROM VENDAS
ORDER BY DATA_VENDA 

-- selecione todos vendas quando a forma de pagamento for a prazo		
SELECT *
FROM ARECEBER 
WHERE ID_MODALIDADE IN (
    SELECT ID_MODALIDADE
    FROM MODALIDADE
   
    WHERE A_PRAZO = 'S'
)

-- Visualizar Lista de Valores a Receber		
SELECT * FROM ARECEBER
WHERE STATUS_RECEBIMENTO = 'Pendente'
GO

-- Visualizar Lista de funcionários		
SELECT * FROM FUNCIONARIO
GO

-- Cadastro De Produtos		
INSERT INTO PRODUTOS(NOME_PRODUTO, VALOR) VALUES ('Calça exercito' , 75)
-- Exclusão De Produtos		
DELETE FROM PRODUTOS WHERE ID_PRODUTO = 3079
-- Exclusão Itens na Venda		
DELETE FROM VENDAS
WHERE ID_VENDAS = '1'
GO

-- Cadastro de Itens na Venda		
INSERT INTO VENDAS (DATA_VENDA, VALOR_BRUTO, VALOR_DESCONTO, VALOR_LIQUIDO, ID_CLIENTE_FK, ID_FUNCIONARIO_FK) 
VALUES ('2024-11-11', 200.00, 20.00, 180.00, 1, 2)
GO

-- Quantidade de vendas 		
SELECT COUNT(*) FROM VENDAS
-- Soma do valor líquido de vendas		
SELECT SUM(VALOR_LIQUIDO) FROM VENDAS
-- Venda de maior valor bruto		
SELECT MAX(VALOR_BRUTO) FROM VENDAS
-- Venda de menor valor bruto		
SELECT MIN(VALOR_BRUTO) FROM VENDAS
-- Media de todas as vendas		
SELECT AVG(VALOR_BRUTO) FROM VENDAS
-- Média do valor brutor de todas as vendas		
SELECT AVG(VALOR_BRUTO) FROM VENDAS
-- Selecionar vendedores pesquisando primeiro nome		
SELECT * FROM FUNCIONARIOS f 
WHERE NOME_FUNCIONARIO LIKE 'Carlos%'

-- Query para descobrir nr de vendas feitas por funcionário em cada dia		
SELECT v.DATA_VENDA, f.ID_FUNCIONARIO, f.NOME_FUNCIONARIO, COUNT(v.DATA_VENDA) AS NR_VENDAS_DIA FROM VENDAS v
JOIN FUNCIONARIOS f ON f.ID_FUNCIONARIO = v.ID_FUNCIONARIO_FK 
GROUP BY v.DATA_VENDA 
HAVING COUNT(v.DATA_VENDA) >=1
ORDER BY v.DATA_VENDA 