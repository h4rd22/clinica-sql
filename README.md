# Clínica SQL

Banco de dados de uma clínica médica em Oracle, com sete tabelas, dados fictícios e cinco consultas que respondem perguntas do dia a dia: quem ainda não pagou, quais cidades não têm nenhuma consulta, quanto cada paciente gastou.

```mermaid
erDiagram
    ESPECIALIDADES ||--o{ MEDICOS : tem
    MEDICOS ||--o{ CONSULTAS : atende
    PACIENTES ||--o{ CONSULTAS : marca
    CONSULTAS ||--o{ ITENS_CONSULTA : inclui
    PROCEDIMENTOS ||--o{ ITENS_CONSULTA : aparece
    CONSULTAS ||--o{ PAGAMENTOS : recebe
```

## Rodar

No SQL Developer, abra e execute cada arquivo com F5, nesta ordem:

1. `01_tabelas.sql` cria as tabelas.
2. `02_dados.sql` insere os dados.
3. `03_consultas.sql` mostra as cinco consultas.

A saída esperada está em [`resultado.txt`](resultado.txt).

## As consultas

| | Pergunta | O que usa |
|---|---|---|
| 1 | Quais médicos cada especialidade tem? | `LEFT JOIN`, para mostrar a que está sem médico |
| 2 | Quanto custou cada consulta realizada? | `INNER JOIN` e `GROUP BY` |
| 3 | Quantas consultas vieram de cada cidade? | `COUNT` da coluna, que conta zero onde não houve consulta |
| 4 | Quem gastou mais de R$ 300 em 2025? | `HAVING`, porque o filtro é sobre a soma |
| 5 | Quais consultas realizadas não foram pagas? | `LEFT JOIN` com `IS NULL` |

Na quinta, o `LEFT JOIN` mantém as consultas sem pagamento, e o `IS NULL` deixa só elas.

O preço fica gravado no item da consulta, além de existir na tabela de procedimentos. Assim, um reajuste não altera o valor das consultas antigas.
