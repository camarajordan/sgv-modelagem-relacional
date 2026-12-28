# Sistema de Gestão de Vendas: Modelagem Relacional (Eixo 2)

> **Versão consolidada** (espelha o artigo publicado no `camarajordan.dev`, fiel à entrega de 2024/2).
> **Contexto:** Projeto acadêmico desenvolvido em equipe na PUC Minas (Tecnologia em Banco de Dados, Eixo 2, 2024/2).

---

## 1) Por que modelar um sistema de gestão de vendas do zero?

No segundo eixo de Tecnologia em Banco de Dados na PUC Minas (2024/2), nossa equipe precisava projetar e implementar um banco de dados relacional do zero. Escolhemos o cenário de um pequeno comércio varejista de vestuário (SGV, Sistema de Gerência Varejista) para reunir em uma única base os cadastros que costumam ficar espalhados em planilhas: clientes, funcionários, produtos, vendas e recebíveis.

A proposta conceitual menciona compras de mercadorias e contas a pagar como parte da rotina de loja, mas o banco físico entregue concentra o escopo em vendas, itens vendidos, cadastros de apoio, modalidades de pagamento e contas a receber (oito tabelas MySQL populadas com dados sintéticos).

> **Imagem (largura total):** `assets/eixo2-modelo-relacional.jpg` (Figura 2 do relatório final, modelo relacional no DBeaver)

---

## 2) Do minimundo e 36 requisitos às 8 tabelas no MySQL

*(Layout 2 colunas: texto e DER à esquerda, bloco de código real à direita.)*

Partimos de um minimundo de varejo e mapeamos 36 requisitos funcionais (Q1 a Q36) divididos entre Operador, Gerente, RH e Diretoria. Cada consulta desejada ajudou a definir as oito entidades do diagrama conceitual e seus relacionamentos.

Na passagem para o MySQL (engine InnoDB), LOCALIDADES passou a atender tanto CLIENTES quanto FUNCIONARIOS por meio do CEP único. A tabela VENDAS centraliza data, valores bruto, desconto e líquido, e se conecta aos itens da compra e ao controle financeiro.

> **Diagrama (coluna esquerda):** `assets/eixo2-modelo-conceitual.jpeg` (Figura 1, DER conceitual)

Nos relacionamentos de detalhe, ITENS_SAIDA e ARECEBER usam chaves estrangeiras com ON UPDATE CASCADE e ON DELETE CASCADE a partir de VENDAS.

```sql
-- bd_pmg_arrecad.ITENS_SAIDA definition e VENDAS definition
-- (trecho de t1_12853969_CRIACAO_OBJETOS_SISTEMA_VENDAS.sql)
```

---

## 3) Consultas SQL para acompanhar produtos, equipe e recebíveis

*(Layout 2 colunas: texto, lista e print do DBeaver à esquerda, SQL real à direita.)*

Com o banco populado com dados sintéticos de loja de vestuário (camisas, bermuda, jaquetas, clientes e equipe fictícios), traduzimos os requisitos do relatório em consultas SQL executadas no DBeaver:

- **Financeiro por modalidade:** comparação entre valor vendido e valor recebido em Boleto, Cartão de Crédito e Dinheiro/Pix (Q9).
- **Catálogo e equipe:** ranking de produtos mais vendidos (Q14), total de itens por vendedor (Q19) e faturamento bruto por atendente (Q20).
- **Rotina operacional e CRUD:** subconsultas com IN para clientes por CEP e vendas a prazo, agregações de caixa e testes de INSERT, UPDATE e DELETE registrados com capturas Antes e Depois.

> **Imagem (coluna esquerda):** `assets/eixo2-dbeaver-modalidade.png` (recorte da pág. 7 de `Querys_Etapa4.pdf`)

```sql
-- Visualizar valores recebidos por modalidade
select A.Nome as 'Modalidade',
SUM(B.VALOR) as 'Vendido',
SUM(B.VALOR_PAGO) as 'Recebido'
from MODALIDADE A inner join ARECEBER B on (A.ID_MODALIDADE = B.ID_MODALIDADE)
GROUP by A.NOME

-- Visualizar lista de produtos mais vendidos
SELECT P.NOME_PRODUTO AS Produto, SUM(ISD.QUANTIDADE) AS Total_Vendido
FROM ITENS_SAIDA ISD
JOIN PRODUTOS P ON ISD.ID_PRODUTO_FK = P.ID_PRODUTO
GROUP BY P.NOME_PRODUTO
ORDER BY Total_Vendido DESC;
```

---

## 4) Levando o MySQL para Python e Pandas no Google Colab

*(Layout 2 colunas: texto à esquerda, código Python real à direita.)*

Na Etapa 5, conectamos o banco MySQL remoto (bd_pmg_arrecad) a um notebook no Google Colab usando SQLAlchemy e PyMySQL. O notebook descobria as oito tabelas pelo catálogo do banco e exportava cada uma para CSV com pd.read_sql.

A partir desses DataFrames, a equipe espelhou em Python as consultas de SELECT, JOIN, GROUP BY, subconsultas e operações de INSERT, UPDATE e DELETE feitas em SQL. Ao lado está a tradução da consulta de modalidades da seção anterior com pd.merge e groupby.

```python
# Importando as tabelas como arquivo CSV para o notebook
for table_name in table_names:
    query = f"SELECT * FROM {table_name}"
    df = pd.read_sql(query, engine)
    df.to_csv(f"{table_name}.csv", index=False)

merged_data = pd.merge(modalidade, aReceber, on="ID_MODALIDADE", how="inner")
resultado = merged_data.groupby("NOME").agg(
    Vendido=("VALOR", "sum"),
    Recebido=("VALOR_PAGO", "sum")
).reset_index()
```

---

## 5) Próximos passos

A entrega original de 2024/2 está preservada aqui para documentar como o projeto foi construído. Na conclusão do relatório final, a equipe registrou que o trabalho abriu caminho para evoluções naturais:

- Expandir o modelo para cobrir compras de mercadorias, controle de estoque e contas a pagar, completando a visão inicial do SGV.
- Adicionar regras de integridade, views analíticas e rotinas automatizadas diretamente no MySQL.
- Conectar uma camada de BI sobre o banco relacional para acompanhar vendas, equipe e recebíveis fora do DBeaver.
