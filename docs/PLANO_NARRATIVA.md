# Plano de Narrativa — `eixo2-bd`

> **Alinhamento:** segue `.agents/skills/narrativa-case-dados/SKILL.md` e `docs/DESIGN_SYSTEM.md`.
> **Estilo:** fluxo natural de artigo (estilo Valerie Junk), fiel ao que foi originalmente entregue em 2024/2, sem tom de auditoria, zero `·`, sem SVG artificial e sem embed Power BI (o projeto não possui arquivo `.pbix`).
> **Status:** aguardando respostas da entrevista e aprovação antes de editar `index.html`, `scripts/app.js` ou `styles/`.

---

## 1. Estrutura da Narrativa (5 blocos numerados)

### `1) Por que modelar um sistema de gestão de vendas do zero?` *(largura total)*
- **Abertura humana (2 a 3 parágrafos curtos):** contexto do Eixo 2 na PUC Minas (2024/2) e o desafio prático de tirar um pequeno comércio varejista de controles isolados entre cadastro de clientes, equipe, produtos, vendas e recebíveis.
- **Escopo honesto em 1 frase:** a proposta geral do varejo menciona compras e contas a pagar, mas o banco relacional entregue concentra o escopo em **vendas, itens vendidos, clientes, funcionários, localidades, modalidades de pagamento e contas a receber** (8 tabelas InnoDB com dados sintéticos de vestuário).
- **Visual de visão geral (largura total):** `Figura 2` do PDF final (modelo de implementação relacional no DBeaver) **ou** `Figura 1` (DER conceitual já publicado em `assets/eixo2-modelo-conceitual.jpeg`) — a confirmar na entrevista abaixo.

### `2) Do minimundo e 36 requisitos às 8 tabelas no MySQL` *(2 colunas `case-split`)*
- **Coluna esquerda:** explicação de como os 36 requisitos (`Q1` a `Q36`, distribuídos entre `Operador`, `Gerente`, `RH` e `Diretoria`) orientaram o desenho das 8 entidades, o reuso da tabela `LOCALIDADES` por `CLIENTES` e `FUNCIONARIOS` e o vínculo entre `VENDAS`, `ITENS_SAIDA`, `ARECEBER` e `MODALIDADE`.
- **Visual complementar na coluna esquerda:** diagrama conceitual (`eixo2-modelo-conceitual.jpeg`) ou diagrama de esquema (`Figura 3`, se escolhido na entrevista).
- **Coluna direita (`<pre><code>` SQL real):** trecho de `t1_12853969_CRIACAO_OBJETOS_SISTEMA_VENDAS.sql` com `CREATE TABLE VENDAS` e `CREATE TABLE ITENS_SAIDA`, destacando PKs, FKs e ações referenciais (`ON UPDATE CASCADE` / `ON DELETE CASCADE`).

### `3) Consultas SQL para acompanhar produtos, equipe e recebíveis` *(2 colunas `case-split` + print DBeaver opcional)*
- **Coluna esquerda:** como as perguntas de negócio viraram consultas reais em MySQL testadas no DBeaver (ranking de produtos, desempenho por vendedor, vendas por forma de pagamento, vendido vs. recebido por modalidade e validações de `INSERT`, `UPDATE` e `DELETE` com capturas "Antes" e "Depois").
- **Coluna direita (`<pre><code>` SQL real):** duas consultas reais de `t1_12853971_QUERYS_FUNCOES.sql` (*Valores recebidos por modalidade* e *Produtos mais vendidos*).
- **Visual opcional (abaixo ou na esquerda):** recorte real de `Querys_Etapa4.pdf` (pág. 7: grade do DBeaver de `Modalidade / Vendido / Recebido`, ou pág. 6: vendas por forma de pagamento).

### `4) Levando o MySQL para Python e Pandas no Google Colab` *(2 colunas `case-split`)*
- **Coluna esquerda:** explicação do notebook da Etapa 5 no Google Colab: conexão ao banco `bd_pmg_arrecad` via `SQLAlchemy` + `PyMySQL`, exportação automática das 8 tabelas para CSV e tradução das consultas SQL para operações em DataFrames Pandas (`merge`, `groupby`, `agg`, `isin`).
- **Coluna direita (`<pre><code>` Python real):** trecho real do notebook `t1_13022220_NOTEBOOK_IMPORTAR_NO_COLAB_GRUPO4-para-inspecao.ipynb` com o espelho em Pandas da consulta de modalidade (`pd.merge` + `groupby("NOME").agg(Vendido=..., Recebido=...)`) ou o loop de exportação com `pd.read_sql`.

### `5) Próximos passos` *(largura total + stack + downloads no rodapé)*
- Fiel à conclusão da página 6 do PDF final:
  - Ampliar o modelo para cobrir compras, controle de estoque e contas a pagar.
  - Evoluir regras e automações no próprio SGBD (restrições adicionais, views e rotinas).
  - Conectar uma camada de BI/dashboard sobre a base relacional para acompanhar os indicadores fora do DBeaver.
- **Rodapé:** mantém os links já catalogados em `scripts/project-downloads.js` (Etapas 1 a 5, scripts SQL, notebook redigido e PDFs). Sem embed Power BI.

---

## 2. Inventário de Figuras Originais para a Etapa 2

| Arquivo sugerido em `assets/` | Origem exata | Status | Onde entra |
| :--- | :--- | :---: | :--- |
| `eixo2-modelo-conceitual.jpeg` | PDF final, Figura 1 (pág. 4) / DOCX `word/media/image1.jpeg` | **Já existe** | Bloco `1)` ou `2)` |
| `eixo2-modelo-relacional.jpg` | PDF final, Figura 2 (pág. 5) / DOCX `word/media/image2.jpg` | Pendente de extração | Bloco `1)` (visão geral no DBeaver) |
| `eixo2-diagrama-esquema.jpg` | PDF final, Figura 3 (pág. 5) / DOCX `word/media/image3.jpg` | Opcional (extrair se aprovado) | Bloco `2)` |
| `eixo2-dbeaver-modalidade.png` | `Querys_Etapa4.pdf`, pág. 7 (grade `Modalidade / Vendido / Recebido`) | Opcional (recortar se aprovado) | Bloco `3)` |

---

## 3. Trechos Reais de Código para `<pre><code>`

| Bloco | Arquivo-fonte | Trecho exato | Observação |
| :--- | :--- | :--- | :--- |
| **`2)`** | `t1_12853969_CRIACAO_OBJETOS_SISTEMA_VENDAS.sql` | `CREATE TABLE VENDAS` (linhas 104 a 121) e `CREATE TABLE ITENS_SAIDA` (linhas 58 a 75) | Mostra PKs, FKs e `ON DELETE/UPDATE CASCADE` |
| **`3)`** | `t1_12853971_QUERYS_FUNCOES.sql` | *Valores recebidos por modalidade* (linhas 36 a 41) e *Produtos mais vendidos* (linhas 61 a 66) | Liga direto ao requisito de Diretoria (`Q9`) e Gerência (`Q14`) |
| **`4)`** | `t1_13022220_NOTEBOOK_IMPORTAR_NO_COLAB_GRUPO4-para-inspecao.ipynb` | Célula de exportação `SELECT *` para CSV (loop com `pd.read_sql`) ou célula espelho de modalidade (`pd.merge` + `groupby("NOME").agg(...)`) | Código real do Colab, sem credenciais nem strings informais |

---

## 4. Perguntas Rápidas de Entrevista (antes da Etapa 2)

1. **Motivação real:** o que levou o grupo a escolher um pequeno varejo de vestuário (SGV) como tema do Eixo 2? Alguma inspiração prática ou foi proposta aberta da disciplina?
2. **O que ficou de fora de propósito:** a introdução do PDF cita compras, estoque e contas a pagar, mas o banco entregue foca em vendas, itens e contas a receber. Isso foi um corte consciente de escopo pelo prazo do semestre?
3. **Figuras originais:** você prefere abrir o artigo com a **Figura 2** (modelo relacional no DBeaver) ou com a **Figura 1** (DER conceitual que já está no site)? Quer incluir também a **Figura 3** (diagrama de esquema) e um print real de resultado no DBeaver (ex.: `Modalidade / Vendido / Recebido` na pág. 7 de `Querys_Etapa4.pdf`)?
4. **Blocos `<pre><code>`:** concorda com os três recortes acima (DDL de `VENDAS`/`ITENS_SAIDA`, SQL de modalidade + produtos mais vendidos e espelho Python/Pandas no Colab), ou prefere destacar alguma outra consulta?
