--Script de Inserção da Tabela ARECEBER 
INSERT INTO bd_pmg_arrecad.ARECEBER (ID_VENDA,VALOR,VALOR_PAGO,VALOR_ABERTO,DATA_VENCIMENTO,STATUS_VENDA,ID_CLIENTE_FK,DATA_VENDA,ID_MODALIDADE) VALUES
	 (213,147.00,0.00,147.00,'2023-11-03','EM ABERTO',3,'2023-11-03',2),
	 (215,129.00,0.00,129.00,'2023-11-05','EM ABERTO',5,'2023-11-05',2),
	 (216,258.00,0.00,258.00,'2023-11-06','EM ABERTO',6,'2023-11-06',2),
	 (217,387.00,387.00,0.00,'2023-11-08','PAGO',8,'2023-11-08',4),
	 (218,398.00,0.00,398.00,'2023-11-09','EM ABERTO',9,'2023-11-09',2),
	 (219,199.00,199.00,0.00,'2023-11-10','PAGO',10,'2023-11-10',3),
	 (220,578.00,0.00,578.00,'2023-11-11','EM ABERTO',11,'2023-11-11',2),
	 (221,199.00,199.00,0.00,'2023-11-12','PAGO',12,'2023-11-12',4),
	 (222,258.00,0.00,258.00,'2023-11-13','EM ABERTO',13,'2023-11-13',2),
	 (224,258.00,0.00,258.00,'2023-11-15','EM ABERTO',15,'2023-11-15',2);



--Script de Inserção da Tabela CLIENTES
INSERT INTO bd_pmg_arrecad.CLIENTES (NOME_CLIENTE,SEXO,RUA,BAIRRO,NUMERO,DATA_NASCIMENTO,CEP_FK) VALUES
	 ('Ana Silva','Feminino','Rua A','Centro','100','1985-01-15',30509440),
	 ('Bruno Souza','Masculino','Rua B','Lourdes','200','1990-02-20',30544472),
	 ('Carlos Pereira','Masculino','Rua C','Funcionários','300','1982-03-25',30995032),
	 ('Daniela Costa','Feminino','Rua D','Savassi','400','1995-04-30',30810230),
	 ('Eduardo Lima','Masculino','Rua E','Santa Efigênia','500','1988-05-05',31018705),
	 ('Fernanda Alves','Feminino','Rua F','Floresta','600','1992-06-10',31427766),
	 ('Helena Rodrigues','Feminino','Rua H','Santo Antônio','800','1996-08-20',31590814),
	 ('Igor Fernandes','Masculino','Rua I','São Pedro','900','1987-09-25',31304677),
	 ('Juliana Oliveira','Feminino','Rua J','Cidade Jardim','1000','1991-10-30',31644190),
	 ('Lucas Santos','Masculino','Rua K','Barro Preto','1100','1984-11-05',31638758);



--Script de Inserção da Tabela FUNCIONARIOS
INSERT INTO bd_pmg_arrecad.FUNCIONARIOS (NOME_FUNCIONARIO,RUA,NUMERO,BAIRRO,CEP_FK) VALUES
	 ('Carlos Santos','Rua A','100','Centro',31238728),
	 ('Ana Pereira','Rua B','200','Savassi',31621943),
	 ('Pedro Gomes','Rua C','300','Lourdes',30290329),
	 ('Mariana Costa','Rua D','400','Santo Agostinho',30609901),
	 ('Rafael Oliveira','Rua E','500','Funcionários',30253059),
	 ('Fernanda Souza','Rua F','600','Sion',30218465),
	 ('Lucas Mendes','Rua G','700','Barro Preto',30279756),
	 ('Juliana Almeida','Rua H','800','Cidade Nova',31060105),
	 ('Bruno Ferreira','Rua I','900','Serra',30340257),
	 ('Camila Rodrigues','Rua J','1000','Floresta',30213727);



--Script de Inserção da Tabela ITENS_SAIDA
INSERT INTO bd_pmg_arrecad.ITENS_SAIDA (ID_PRODUTO_FK,QUANTIDADE,DESCONTO,VALOR_UNITARIO,VALOR_TOTAL,ID_VENDA) VALUES
	 (2050,3,0.00,49.00,147.00,213),
	 (2051,2,0.00,129.00,258.00,214),
	 (2052,1,0.00,129.00,129.00,215),
	 (2053,2,0.00,129.00,258.00,216),
	 (2055,3,0.00,129.00,387.00,217),
	 (2056,2,0.00,199.00,398.00,218),
	 (2057,1,0.00,199.00,199.00,219),
	 (2058,2,0.00,289.00,578.00,220),
	 (2059,1,0.00,199.00,199.00,221),
	 (2060,2,0.00,129.00,258.00,222);



--Script de Inserção da Tabela LOCALIDADES
INSERT INTO bd_pmg_arrecad.LOCALIDADES (LOCALIDADE_CEP,LOCALIDADE_NOME,LOCALIDADE_IBGE) VALUES
	 (11077441,'São Paulo',3550308),
	 (20373814,'Rio de Janeiro',3304557),
	 (29042721,'Vitória',3205309),
	 (31681915,'Belo Horizonte',3106200),
	 (41846286,'Salvador',2927408),
	 (49009284,'Aracaju',2800308),
	 (52084374,'Recife',2611606),
	 (57019542,'Maceió',2704302),
	 (58089274,'João Pessoa',2507507),
	 (59087745,'Natal',2408102);
I


--Script de Inserção da Tabela MODALIDADES
INSERT INTO bd_pmg_arrecad.MODALIDADE (NOME,A_PRAZO,PRAZO_VENCIMENTO) VALUES
	 ('Boleto','S',30),
	 ('Cartão de Crédito','N',NULL),
	 ('Dinheiro/Pix','N',NULL),
	 ('credito','sim',10);
	 


--Script de Inserção da Tabela PRODUTOS
INSERT INTO bd_pmg_arrecad.PRODUTOS (NOME_PRODUTO,VALOR) VALUES
	 ('Calça exército',200),
	 ('Camisa Estampada Colorida',129),
	 ('Bermuda Robert Pierre',49),
	 ('Camisa Vintage Croft & Barrow',129),
	 ('Camisa Vintage Boo Jo',129),
	 ('Camisa Estampada PavÃ£o',129),
	 ('Camisa Vintage Colorida You Too',129),
	 ('Camisa Windmili',129),
	 ('Jaqueta Jeans Cropped Vintage',199),
	 ('Jaqueta Narrow Jeans',199);


--Script de Inserção da Tabela VENDAS
INSERT INTO bd_pmg_arrecad.VENDAS (DATA_VENDA,VALOR_BRUTO,VALOR_DESCONTO,VALOR_LIQUIDO,ID_CLIENTE_FK,ID_FUNCIONARIO_FK) VALUES
	 ('2023-11-15',147.00,0.00,147.00,3,12),
	 ('2023-11-04',258.00,0.00,258.00,4,13),
	 ('2023-11-05',129.00,0.00,129.00,5,14),
	 ('2023-11-06',258.00,0.00,258.00,6,15),
	 ('2023-11-08',387.00,0.00,387.00,8,11),
	 ('2023-11-15',398.00,0.00,398.00,9,12),
	 ('2023-11-10',199.00,0.00,199.00,10,13),
	 ('2023-11-11',578.00,0.00,578.00,11,14),
	 ('2023-11-12',199.00,0.00,199.00,12,15),
	 ('2023-11-13',258.00,0.00,258.00,13,10);