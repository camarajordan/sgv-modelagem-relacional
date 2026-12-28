# Sistema de Gestão de Vendas — Modelagem Relacional

> **Status:** Estudo de caso implementado no portfólio (`scripts/app.js` e prancha `005` em `index.html`). Artigo consolidado em [`POST_ESTUDO_DE_CASO.md`](./POST_ESTUDO_DE_CASO.md).
> **Imagens extraídas dos originais (em `assets/`):** `eixo2-modelo-relacional.jpg` (Figura 2, `word/media/image2.jpg` do `.docx` da Etapa 4), `eixo2-modelo-conceitual.jpeg` (Figura 1, `word/media/image1.jpeg`) e `eixo2-dbeaver-modalidade.png` (recorte da pág. 7 de `Querys_Etapa4.pdf`).
> **Origem:** Projeto acadêmico desenvolvido em equipe na PUC Minas (Curso de Tecnologia em Banco de Dados, Eixo 2, 2024/2).

---

## Metadados do Projeto

| Campo | Valor |
| :--- | :--- |
| **ID no portfólio** | `eixo2-bd` |
| **Título** | Sistema de Gestão de Vendas — Modelagem Relacional |
| **Período** | `2024/2` (Eixo 2: Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional, PUC Minas) |
| **Área** | `Dados & SQL` |
| **Stack** | `MySQL, SQL, DDL, DML, DBeaver, Google Colab, Python, Pandas, SQLAlchemy` |
| **Status** | Concluído (entregue em 2024/2) |
| **Tipo de dados** | 100% fictícios/sintéticos de varejo de vestuário |
| **Repositório de apoio** | https://github.com/camarajordan/ProjetoEixo2 |

---

## Arquivos-Fonte Originais (somente referência, sem cópia binária)

Nenhum arquivo binário (`.pdf`, `.docx`, `.ipynb`, `.jpeg`, `.png`) foi copiado para esta pasta. Todos permanecem nos caminhos originais abaixo:

| Artefato | Caminho relativo no repositório | Tamanho | Papel no projeto |
| :--- | :--- | :--- | :--- |
| **Documentação final (Etapa 5)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974040_entrega_da_tarefa_da_etapa_5/t1_13022222_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional_FINAL.pdf` | 581.219 bytes (6 págs.) | Introdução, minimundo, 36 requisitos (`Q1` a `Q36`), DER, modelo lógico no DBeaver, diagrama de esquema e conclusão |
| **Evidências de execução SQL (Etapa 5)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974040_entrega_da_tarefa_da_etapa_5/t1_13022225_Querys_Etapa4.pdf` | 851.277 bytes (15 págs.) | Capturas de execução no DBeaver para `SELECT`, `DELETE`, `UPDATE` e `INSERT` |
| **Notebook Google Colab (Etapa 5)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974040_entrega_da_tarefa_da_etapa_5/t1_13022220_NOTEBOOK_IMPORTAR_NO_COLAB_GRUPO4-para-inspecao.ipynb` | 24.225 bytes (36 células) | Conexão MySQL via SQLAlchemy e PyMySQL, exportação CSV e espelhamento das queries em Pandas |
| **Script DDL (Etapa 4)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853969_CRIACAO_OBJETOS_SISTEMA_VENDAS.sql` | 4.696 bytes (121 linhas) | Criação das 8 tabelas InnoDB do schema `bd_pmg_arrecad`, chaves primárias, índices e FKs |
| **Script DML (Etapa 4)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853970_POPULACAO_BANCO_SISTEMA-VENDAS.sql` | 4.956 bytes (110 linhas) | Carga de dados sintéticos de varejo de vestuário para as 8 tabelas |
| **Script de queries e funções (Etapa 4)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853971_QUERYS_FUNCOES.sql` | 5.258 bytes (165 linhas) | Consultas com `JOIN`, `GROUP BY`, `HAVING`, subconsultas, agregações e operações CRUD |
| **Documento editável (Etapa 4)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974036_entrega_da_tarefa_da_etapa_4/t1_12853968_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional_ETAPA4.docx` | 334.393 bytes | Versão `.docx` contendo as mídias originais `word/media/image1.jpeg`, `image2.jpg` e `image3.jpg` |
| **Entregas anteriores (Etapas 1, 2 e 3)** | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974033_entrega_da_tarefa_da_etapa_1/t1_12239020_Projeto BD SGV.pdf` | 115.216 bytes | Evolução inicial da proposta do SGV |
| | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974034_entrega_da_tarefa_da_etapa_2/t1_12485562_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional-4.pdf` | 401.740 bytes | Evolução intermediária da modelagem |
| | `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974032_entrega_da_tarefa_da_etapa_3/t1_12630180_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional.pdf` | 461.875 bytes | Consolidação pré-implementação |
| **Imagem já publicada no site** | `assets/eixo2-modelo-conceitual.jpeg` | 55.685 bytes | Modelo conceitual (DER) exibido atualmente no estudo de caso |

---

## Resumo da Entrega

O projeto propõe o **SGV (Sistema de Gerência Varejista)**, um banco de dados relacional em MySQL (`ENGINE=InnoDB`, schema `bd_pmg_arrecad`) voltado às operações de um pequeno comércio local. A especificação parte de um minimundo de varejo e de 36 requisitos funcionais (`Q1` a `Q36`) divididos entre `Gerente`, `Operador`, `RH` e `Diretoria`. O modelo físico implementado reúne 8 tabelas (`LOCALIDADES`, `MODALIDADE`, `PRODUTOS`, `CLIENTES`, `FUNCIONARIOS`, `VENDAS`, `ITENS_SAIDA` e `ARECEBER`) populadas com dados sintéticos de loja de vestuário. As consultas e operações CRUD foram executadas e registradas no DBeaver e, na etapa final, espelhadas em Python e Pandas dentro de um notebook no Google Colab.

---

## Documentos desta Pasta

1. [`01-documentacao-final.md`](./01-documentacao-final.md): extração estruturada do PDF final (6 páginas), com minimundo, tabela completa dos 36 requisitos (`Q1` a `Q36`), entidades, diagramas e conclusão.
2. [`02-estrutura-ddl-dml.md`](./02-estrutura-ddl-dml.md): esquema físico das 8 tabelas MySQL (chaves primárias, colunas, tipos, índices e chaves estrangeiras) e resumo da população DML.
3. [`03-queries-e-notebook-colab.md`](./03-queries-e-notebook-colab.md): catálogo das consultas e operações SQL (`QUERYS_FUNCOES.sql` e `Querys_Etapa4.pdf`) e fluxo do notebook no Google Colab.
4. [`PLANO_NARRATIVA.md`](./PLANO_NARRATIVA.md): plano da narrativa em fluxo natural de artigo (`1)` a `5)`), layout em 2 colunas e largura total, inventário de figuras originais, blocos `<pre><code>` e perguntas rápidas de entrevista.
5. [`POST_ESTUDO_DE_CASO.md`](./POST_ESTUDO_DE_CASO.md): versão consolidada do artigo publicado no site.
