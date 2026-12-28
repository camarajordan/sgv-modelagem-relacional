# 02 — Estrutura Física (DDL) e População (DML)

> Extração fiel dos scripts SQL entregues na Etapa 4:
> - DDL: `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853969_CRIACAO_OBJETOS_SISTEMA_VENDAS.sql` (121 linhas)
> - DML: `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853970_POPULACAO_BANCO_SISTEMA-VENDAS.sql` (110 linhas)

---

## 1. Visão Geral do Schema Físico

- **SGBD:** MySQL (`bd_pmg_arrecad`)
- **Engine:** `InnoDB` em todas as 8 tabelas
- **Charset:** `DEFAULT CHARSET=utf8`
- **Padrão de chaves primárias:** inteiros `int(11) NOT NULL AUTO_INCREMENT`

---

## 2. Resumo das 8 Tabelas (DDL)

| Tabela | Chave primária (PK) | Colunas e tipos exatos no DDL | Índices e chaves estrangeiras (FK) |
| :--- | :--- | :--- | :--- |
| **`LOCALIDADES`** | `LOCALIDADE_ID` (`int(11) AUTO_INCREMENT`) | `LOCALIDADE_CEP int(11) NOT NULL`, `LOCALIDADE_NOME varchar(100) NOT NULL`, `LOCALIDADE_IBGE int(11) NOT NULL` | `UNIQUE KEY Localidades_UNIQUE (LOCALIDADE_CEP)` |
| **`MODALIDADE`** | `ID_MODALIDADE` (`int(11) AUTO_INCREMENT`) | `NOME varchar(100) NOT NULL`, `A_PRAZO varchar(100) NOT NULL`, `PRAZO_VENCIMENTO int(11) DEFAULT NULL` | Sem FKs |
| **`PRODUTOS`** | `ID_PRODUTO` (`int(11) AUTO_INCREMENT`) | `NOME_PRODUTO varchar(100) NOT NULL`, `VALOR decimal(10,0) NOT NULL` | Sem FKs |
| **`CLIENTES`** | `ID_CLIENTE` (`int(11) AUTO_INCREMENT`) | `NOME_CLIENTE varchar(100) NOT NULL`, `SEXO varchar(100)`, `RUA varchar(100)`, `BAIRRO varchar(100)`, `NUMERO varchar(20)`, `DATA_NASCIMENTO date`, `CEP_FK int(11)` | `KEY CLIENTES_LOCALIDADES_FK (CEP_FK)`<br>`FK CLIENTES_LOCALIDADES_FK -> LOCALIDADES(LOCALIDADE_CEP) ON UPDATE CASCADE` |
| **`FUNCIONARIOS`** | `ID_FUNCIONARIO` (`int(11) AUTO_INCREMENT`) | `NOME_FUNCIONARIO varchar(100) NOT NULL`, `RUA varchar(100)`, `NUMERO varchar(20)`, `BAIRRO varchar(100)`, `CEP_FK int(11)` | `KEY FUNCIONARIOS_LOCALIDADES_FK (CEP_FK)`<br>`FK FUNCIONARIOS_LOCALIDADES_FK -> LOCALIDADES(LOCALIDADE_CEP) ON UPDATE CASCADE` |
| **`VENDAS`** | `ID_VENDAS` (`int(11) AUTO_INCREMENT`) | `DATA_VENDA date NOT NULL`, `VALOR_BRUTO decimal(10,2) NOT NULL`, `VALOR_DESCONTO decimal(10,2)`, `VALOR_LIQUIDO decimal(10,2) NOT NULL`, `ID_CLIENTE_FK int(11) NOT NULL`, `ID_FUNCIONARIO_FK int(11) NOT NULL` | `KEY VENDAS_CLIENTES_FK (ID_CLIENTE_FK)`<br>`KEY VENDAS_FUNCIONARIOS_FK (ID_FUNCIONARIO_FK)`<br>`FK VENDAS_CLIENTES_FK -> CLIENTES(ID_CLIENTE) ON UPDATE CASCADE`<br>`FK VENDAS_FUNCIONARIOS_FK -> FUNCIONARIOS(ID_FUNCIONARIO) ON UPDATE CASCADE` |
| **`ITENS_SAIDA`** | `ID_ITENS_SAIDA` (`int(11) AUTO_INCREMENT`) | `ID_PRODUTO_FK int(11) NOT NULL`, `QUANTIDADE int(11) NOT NULL`, `DESCONTO decimal(10,2) NOT NULL`, `VALOR_UNITARIO decimal(10,2) NOT NULL`, `VALOR_TOTAL decimal(10,2) NOT NULL`, `ID_VENDA int(11) NOT NULL` | `KEY ITENS_SAIDA_PRODUTOS_FK (ID_PRODUTO_FK)`<br>`KEY ITENS_SAIDA_VENDAS_FK (ID_VENDA)`<br>`FK ITENS_SAIDA_PRODUTOS_FK -> PRODUTOS(ID_PRODUTO) ON UPDATE CASCADE`<br>`FK ITENS_SAIDA_VENDAS_FK -> VENDAS(ID_VENDAS) ON DELETE CASCADE ON UPDATE CASCADE` |
| **`ARECEBER`** | `ID_ARECEBER` (`int(11) AUTO_INCREMENT`) | `ID_VENDA int(11) NOT NULL`, `VALOR decimal(10,2) NOT NULL`, `VALOR_PAGO decimal(10,2)`, `VALOR_ABERTO decimal(10,2)`, `DATA_VENCIMENTO date NOT NULL`, `STATUS_VENDA varchar(100) NOT NULL`, `ID_CLIENTE_FK int(11) NOT NULL`, `DATA_VENDA date NOT NULL`, `ID_MODALIDADE int(11) NOT NULL` | `KEY ARECEBER_CLIENTES_FK (ID_CLIENTE_FK)`<br>`KEY ARECEBER_VENDAS_FK (ID_VENDA)`<br>`KEY ARECEBER_MODALIDADE_FK (ID_MODALIDADE)`<br>`FK ARECEBER_MODALIDADE_FK -> MODALIDADE(ID_MODALIDADE) ON DELETE CASCADE`<br>`FK ARECEBER_VENDAS_FK -> VENDAS(ID_VENDAS) ON DELETE CASCADE ON UPDATE CASCADE` |

Observações estruturais fiéis ao DDL:

- `CLIENTES` e `FUNCIONARIOS` compartilham a tabela `LOCALIDADES` por meio da chave única `LOCALIDADE_CEP` com `ON UPDATE CASCADE`.
- `VENDAS` concentra o cabeçalho da transação (data, valores bruto/desconto/líquido, cliente e funcionário).
- `ITENS_SAIDA` e `ARECEBER` propagam atualizações e exclusões da tabela `VENDAS` via `ON DELETE CASCADE ON UPDATE CASCADE`.
- `ARECEBER` declara índices para `ID_CLIENTE_FK`, `ID_VENDA` e `ID_MODALIDADE` e constraints de chave estrangeira para `MODALIDADE` e `VENDAS`.
- O DDL foi exportado diretamente do banco em uso (`AUTO_INCREMENT=20` em `ARECEBER` e `AUTO_INCREMENT=64` em `CLIENTES`).

---

## 3. População de Dados (DML)

O script `t1_12853970_POPULACAO_BANCO_SISTEMA-VENDAS.sql` reúne **dados 100% sintéticos** simulando um pequeno varejo de vestuário (camisas estampadas e vintage, bermuda, jaquetas jeans e calça).

| Tabela | Linhas no script de amostra | Perfil dos dados sintéticos |
| :--- | :---: | :--- |
| **`LOCALIDADES`** | 10 | Capitais brasileiras (São Paulo, Rio de Janeiro, Vitória, Belo Horizonte, Salvador, Aracaju, Recife, Maceió, João Pessoa e Natal) com códigos IBGE |
| **`MODALIDADE`** | 4 | `Boleto` (`S`, 30 dias), `Cartão de Crédito` (`N`), `Dinheiro/Pix` (`N`) e `credito` (`sim`, 10 dias) |
| **`PRODUTOS`** | 10 | Peças de vestuário com valores entre R$ 49 e R$ 200 |
| **`CLIENTES`** | 10 | Nomes e endereços fictícios em bairros de Belo Horizonte (Centro, Lourdes, Funcionários, Savassi, Santa Efigênia, Floresta, Santo Antônio, São Pedro, Cidade Jardim e Barro Preto) |
| **`FUNCIONARIOS`** | 10 | Nomes e endereços fictícios de equipe de vendas |
| **`VENDAS`** | 10 | Vendas fictícias de novembro de 2023 com valores líquidos entre R$ 129,00 e R$ 578,00 |
| **`ITENS_SAIDA`** | 10 | Itens ligados aos produtos `2050` a `2060` e às vendas `213` a `222`, quantidades de 1 a 3 unidades |
| **`ARECEBER`** | 10 | Lançamentos de recebíveis em novembro de 2023 com status `EM ABERTO` e `PAGO` |

Os identificadores presentes nas inserções de `VENDAS`, `ITENS_SAIDA` e `ARECEBER` (por exemplo, vendas `213` a `224` e produtos `2050` a `2060`) refletem amostras exportadas do banco ativo `bd_pmg_arrecad`, onde já existiam sequências em andamento durante os testes da equipe.
