# 01 — Documentação Final (Etapa 5)

> Extração textual estruturada de `downloads/2024-2/213534_eixo_2_projeto_projeto_e_desenvolvimento_de_sistema_de_banco_de_dados_relacional/974040_entrega_da_tarefa_da_etapa_5/t1_13022222_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional_FINAL.pdf` (6 páginas).
> **Nota de privacidade:** nomes individuais de colegas de equipe e do orientador foram omitidos; o trabalho é registrado como projeto acadêmico coletivo da PUC Minas (Curso de Tecnologia em Banco de Dados, Eixo 2, 2024/2).

---

## 1. Introdução (páginas 1 e 2)

O documento parte do desafio enfrentado por pequenos comércios varejistas: a falta de integração entre as áreas de compras, estoque e vendas prejudica a tomada de decisão e a eficiência operacional. Como contexto de mercado, cita o relatório *OpinionBox (2024)*, segundo o qual "72% dos consumidores esperam que empresas saibam reconhecê-los como indivíduos únicos e identificar seus interesses".

Para atender a esse cenário, a equipe propôs o **Sistema de Gerência Varejista (SGV)** no paradigma relacional, com compatibilidade com os principais SGBDs do mercado. A visão geral descrita na introdução abrange compras de mercadorias, administração de vendas e comissões, cadastro e histórico de clientes, funcionários e controle de contas a receber e a pagar. O trabalho percorre minimundo, requisitos funcionais, projeto conceitual, projeto lógico e projeto físico.

---

## 2. Projeto Conceitual do Banco de Dados (páginas 2 a 4)

### 2.1 Especificação textual do minimundo

O SGV gerencia as informações essenciais de um pequeno comércio:

- Controla as vendas, registrando data, valor total e modalidade de pagamento.
- Cada venda é realizada por um funcionário e para um cliente.
- Clientes têm nome, sexo e data de nascimento.
- Funcionários têm nome, CPF e salário registrados na descrição textual do minimundo.
- Cada item vendido em uma venda está associado a um produto específico do estoque.
- O sistema registra os valores a receber de cada venda, incluindo data de vencimento e valor pago.

### 2.2 Especificação dos requisitos funcionais (Tabela 1, páginas 2 e 3)

A Tabela 1 do PDF reúne **36 requisitos funcionais (`Q1` a `Q36`)**, classificados por grupo de usuário (`Gerente`, `Operador`, `RH` e `Diretoria`) e urgência (`A` para alta, `M` para média e `B` para baixa):

| Query | Descrição | Grupo | Urgência |
| :--- | :--- | :--- | :---: |
| `Q1` | Visualizar Lista de Venda Diária | Gerente | A |
| `Q2` | Cadastro de Clientes | Operador | A |
| `Q3` | Visualizar Cadastro de Clientes | Gerente | M |
| `Q4` | Atualizar Preço Produtos | Gerente | A |
| `Q5` | Editar cadastro de funcionários | RH | B |
| `Q6` | Selecione os clientes que tem cep 31018705 e depois as vendas feitas para esses clientes | Gerente | M |
| `Q7` | Visualizar Lista Produtos | Gerente | B |
| `Q8` | Visualizar itens de vendas | Gerente | M |
| `Q9` | Visualizar valores recebidos por modalidade | Diretoria | M |
| `Q10` | Cadastro de localidade | Gerente | M |
| `Q11` | Cadastro De Funcionários | RH | B |
| `Q12` | Visualizar Lista de Venda por Forma De Pagamento | Diretoria | B |
| `Q13` | Exclusão De Funcionários | RH | B |
| `Q14` | Visualizar lista de produtos mais vendidos | Gerente | B |
| `Q15` | Exclusão de localidades | Gerente | M |
| `Q16` | Visualizar histórico de compra do cliente | Diretoria | M |
| `Q17` | Cadastro De Modalidade | Gerente | M |
| `Q18` | Exclusão De Modalidade | Gerente | M |
| `Q19` | Visualizar total de itens vendidos por funcionário | Diretoria | B |
| `Q20` | Visualizar venda total por funcionário | Diretoria | B |
| `Q21` | Exclusão no Cadastro de Clientes | Gerente | M |
| `Q22` | Visualizar Lista de Venda | Operador | A |
| `Q23` | Selecione todas as vendas quando a forma de pagamento for a prazo | Gerente | M |
| `Q24` | Visualizar Lista de Valores a Receber | Diretoria | M |
| `Q25` | Visualizar Lista de funcionários | RH | B |
| `Q26` | Cadastro De Produtos | Gerente | A |
| `Q27` | Exclusão De Produtos | Gerente | A |
| `Q28` | Exclusão Itens na Venda | Operador | A |
| `Q29` | Cadastro de Itens na Venda | Operador | A |
| `Q30` | Quantidade de vendas | Gerente | A |
| `Q31` | Soma do valor líquido de vendas | Gerente | A |
| `Q32` | Venda de maior valor bruto | Gerente | A |
| `Q33` | Venda de menor valor bruto | Gerente | A |
| `Q34` | Média de todas as vendas | Gerente | A |
| `Q35` | Selecionar vendedores pesquisando primeiro nome | Gerente | A |
| `Q36` | Query para descobrir número de vendas feitas por funcionário em cada dia | Gerente | A |

### 2.3 Modelagem conceitual — DER (página 4)

A **Figura 1** (*Diagrama Entidade Relacional do Banco de Dados SGV*) representa **8 entidades** e seus relacionamentos:

- **Cliente:** nome, sexo e data de nascimento; cada cliente está associado a uma localidade.
- **Localidade:** CEP, nome da localidade e código IBGE (descrita no texto como endereço de clientes e funcionários, compartilhando o bairro nas entidades ligadas).
- **Funcionário:** nome e endereço residencial associado a uma localidade (o texto da seção cita CPF, ausente no diagrama físico implementado).
- **Venda:** data, valor bruto, valor de desconto e valor líquido; cada venda gera registro em `A Receber` e está associada a um ou mais registros de `Itens Saída`.
- **A Receber:** valor total, valor aberto, valor pago, data de vencimento, status da venda e associação a uma modalidade de pagamento.
- **Itens Saída:** quantidade, desconto, valor unitário e valor total; cada item está ligado a um produto específico e a uma venda.
- **Produto:** ID, nome e valor.
- **Modalidade:** formas de pagamento (como à vista, parcelado, boleto e Pix).

---

## 3. Projeto Lógico (seção 4 do PDF, páginas 4 a 6)

A seção lógica do PDF apresenta duas representações complementares do SGV (v1.0):

- **Figura 2 (`Diagrama do modelo de implementação relacional do SGV (V1.0)`):** diagrama ER exportado do DBeaver com as 8 tabelas (`MODALIDADE`, `ARECEBER`, `CLIENTES`, `VENDAS`, `LOCALIDADES`, `FUNCIONARIOS`, `ITENS_SAIDA`, `PRODUTOS`), ícones de tipos de dados, chaves primárias, chaves estrangeiras e linhas de relacionamento.
- **Figura 3 (`Diagrama de esquema do SGV`):** notação tabular clássica de esquema relacional com atributos em caixas horizontais e setas de integridade referencial marcadas como `FK`. O texto abaixo da figura registra que foram mapeadas "9 relações em 8 Entidades" e que o diagrama permite visualizar relações, atributos e restrições de chave independentemente do SGBD comercial.

---

## 4. Conclusão, Anexos e Referências (página 6)

- **Conclusão:** destaca a importância do projeto para compreender o ciclo completo de um banco de dados relacional, da criação das tabelas e definição de relacionamentos até a manipulação e análise com SQL e Pandas. A equipe também registra que a experiência ajudou a identificar melhorias possíveis para evoluções futuras.
- **Anexos:** aponta para os arquivos paralelos contendo os scripts de criação e população das tabelas e as consultas realizadas em SQL e Pandas.
- **Referência bibliográfica:** OpinionBox (2024), *Relatório tendências do varejo 2024*, acesso em 27/08/2024.

---

## 5. Inventário de Figuras Originais no PDF / DOCX

As três figuras do relatório final estão também preservadas como imagens originais dentro do arquivo `.docx` da Etapa 4 (`t1_12853968_Projeto e Desenvolvimento de Sistema de Banco de Dados Relacional_ETAPA4.docx`):

| Figura | Título no PDF final | Mídia interna no DOCX (Etapa 4) | Tamanho aprox. | Situação no site |
| :--- | :--- | :--- | :---: | :--- |
| **Figura 1** | Diagrama Entidade Relacional do Banco de Dados SGV (pág. 4) | `word/media/image1.jpeg` | 102 KB | Já existe em `assets/eixo2-modelo-conceitual.jpeg` |
| **Figura 2** | Diagrama do modelo de implementação relacional do SGV (V1.0) (pág. 5) | `word/media/image2.jpg` | 114 KB | Pendente de extração para `assets/` |
| **Figura 3** | Diagrama de esquema do SGV (pág. 5) | `word/media/image3.jpg` | 59 KB | Pendente de extração (opcional) |
