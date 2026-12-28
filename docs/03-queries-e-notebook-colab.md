# 03 — Consultas SQL e Fluxo do Notebook Google Colab

> Extração fiel de:
> - SQL: `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853971_QUERYS_FUNCOES.sql` (165 linhas)
> - Evidências DBeaver: `.../974040_entrega_da_tarefa_da_etapa_5/t1_13022225_Querys_Etapa4.pdf` (15 páginas)
> - Notebook Colab redigido: `.../974040_entrega_da_tarefa_da_etapa_5/t1_13022220_NOTEBOOK_IMPORTAR_NO_COLAB_GRUPO4-para-inspecao.ipynb` (36 células)

---

## Parte A — Consultas e Operações SQL (`QUERYS_FUNCOES.sql` e `Querys_Etapa4.pdf`)

O arquivo SQL reúne as operações correspondentes aos requisitos do minimundo (`Q1` a `Q36`), organizadas em quatro grupos:

### 1. Consultas analíticas com `JOIN`, `GROUP BY` e `HAVING`

- **Valores recebidos por modalidade (`MODALIDADE` + `ARECEBER`):** compara `SUM(B.VALOR)` (`Vendido`) e `SUM(B.VALOR_PAGO)` (`Recebido`) agrupado por modalidade.
- **Lista de vendas por forma de pagamento (`VENDAS` + `ARECEBER` + `MODALIDADE`):** exibe os atributos da venda junto ao valor a receber e ao nome da modalidade.
- **Ranking de produtos mais vendidos (`ITENS_SAIDA` + `PRODUTOS`):** soma `QUANTIDADE` por produto em ordem decrescente.
- **Total de itens vendidos por funcionário (`ITENS_SAIDA` + `VENDAS` + `FUNCIONARIOS`):** soma a quantidade de peças vendidas por atendente.
- **Venda total por funcionário (`VENDAS` + `FUNCIONARIOS` + `LEFT JOIN ARECEBER`):** totaliza `VALOR_BRUTO` por funcionário em ordem alfabética.
- **Histórico de compra por cliente (`VENDAS` + `CLIENTES`):** lista data, valor líquido e ID da venda para um cliente específico (`ID_CLIENTE = 3`).
- **Número de vendas por funcionário por dia (`VENDAS` + `FUNCIONARIOS`):** conta registros por data com `HAVING COUNT(v.DATA_VENDA) >= 1`.

### 2. Subconsultas com `IN`

- **Vendas por CEP do cliente:** filtra `VENDAS` com `ID_CLIENTE_FK IN (SELECT ID_CLIENTE FROM CLIENTES WHERE CEP_FK = 31018705)`.
- **Recebíveis em modalidades a prazo:** filtra `ARECEBER` com `ID_MODALIDADE IN (SELECT ID_MODALIDADE FROM MODALIDADE WHERE A_PRAZO = 'S')`.

### 3. Agregações e filtros operacionais

- Métricas rápidas de faturamento: `COUNT(*)`, `SUM(VALOR_LIQUIDO)`, `MAX(VALOR_BRUTO)`, `MIN(VALOR_BRUTO)` e `AVG(VALOR_BRUTO)` sobre `VENDAS`.
- Vendas diárias (`DATA_VENDA >= DATE(SYSDATE())`).
- Recebíveis em aberto (`STATUS_VENDA = 'EM ABERTO'` no PDF de execução).
- Busca de funcionário por prefixo (`LIKE 'Carlos%'` no script SQL; `LIKE 'Thiago%'` no PDF de execução).
- Listagens completas de clientes, produtos, funcionários, itens de saída e vendas ordenadas por data.

### 4. Operações CRUD (`INSERT`, `UPDATE`, `DELETE`)

O script inclui comandos de cadastro, atualização e exclusão para `CLIENTES`, `FUNCIONARIOS`, `PRODUTOS`, `LOCALIDADES`, `MODALIDADE` e `VENDAS`. No PDF `Querys_Etapa4.pdf` (páginas 9 a 15), cada operação é apresentada com capturas no DBeaver nos estados "Antes" e "Depois".

### Amostra de resultados visíveis nas grades do DBeaver (`Querys_Etapa4.pdf`, págs. 5 a 8)

| Consulta | Resultado exibido no DBeaver |
| :--- | :--- |
| **Modalidade (Vendido vs. Recebido)** (pág. 7) | `Boleto`: 2.612 vendido, 0 recebido; `Cartão de Crédito`: 457 vendido, 457 recebido; `Dinheiro/Pix`: 586 vendido, 586 recebido |
| **Produtos mais vendidos** (pág. 5) | Top 3 empatados com 3 unidades: `Bermuda Robert Pierre`, `Camisa Windmili` e `Jaqueta Jeans Cropped Vintage` |
| **Itens vendidos por funcionário** (pág. 6) | `Juliana Almeida` (7), `Lucas Mendes` (5), `Camila Rodrigues` (5), `Bruno Ferreira` (4), `Fernanda Souza` (4), `Tiago Santos` (4) |
| **Venda total bruta por funcionário** (pág. 8) | `Camila Rodrigues` (965), `Juliana Almeida` (803), `Fernanda Souza` (716), `Bruno Ferreira` (656), `Lucas Mendes` (595), `Tiago Santos` (586) |

---

## Parte B — Fluxo do Notebook Google Colab

O notebook `t1_13022220_NOTEBOOK_IMPORTAR_NO_COLAB_GRUPO4-para-inspecao.ipynb` contém **36 células** (7 Markdown e 29 de código) e reproduz em Python/Pandas as consultas SQL da Etapa 4. Credenciais de banco foram redigidas na versão de inspeção.

### Etapas do fluxo

1. **Conexão com o MySQL (célula de código 1):** instala `pymysql`, importa `pandas` e `sqlalchemy`, monta a URL `mysql+pymysql` com `sa.engine.URL.create(...)` para o host `bd_pmg_arrecad.mysql.dbaas.com.br` e lista automaticamente todas as tabelas via `engine.dialect.get_table_names(conn)`.
2. **Exportação das tabelas para CSV (célula de código 2):** percorre `table_names`, executa `pd.read_sql(f"SELECT * FROM {table_name}", engine)` e salva cada tabela como `{table_name}.csv` no ambiente do Colab.
3. **Leitura dos CSVs em DataFrames (célula de código 3):** carrega os 8 arquivos em memória (`aReceber`, `clientes`, `funcionarios`, `itensSaida`, `localidades`, `modalidade`, `produtos`, `vendas`). Uma nota em Markdown recomenda reexecutar essa célula caso o usuário queira restaurar os DataFrames originais após células de modificação.
4. **Espelhamento das consultas SQL em Pandas:**
   - **`SELECT` (19 células):** reproduz listagens, filtros (`isin`, `str.startswith`), agregações (`shape[0]`, `sum`, `max`, `min`, média), filtros de data com `datetime`, junções com `merge()` e agrupamentos com `groupby().agg()` / `sort_values()`.
   - **`DELETE` (6 células):** filtragem booleana em memória para `clientes`, `localidades`, `funcionarios`, `modalidade`, `produtos` e `vendas`.
   - **`UPDATE` (2 células):** alteração pontual com `.loc[...] = ...` em `produtos` e `funcionarios`.
   - **`INSERT` (6 células):** criação de novos DataFrames com registros fictícios de teste e anexação via `pd.concat(..., ignore_index=True)` em `produtos`, `localidades`, `vendas`, `clientes`, `funcionarios` e `modalidade`. *(Strings informais usadas apenas durante os testes internos do notebook foram omitidas desta documentação.)*
