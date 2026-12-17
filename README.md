# Análise de Faturamento Líquido e Metas de E-commerce com SQL

Este projeto é sobre uma auditoria financeira em vendas online: calcular a receita líquida real por vendedor descontando cupons promocionais (que podem vir vazios no banco), descartar pedidos cancelados e classificar o atingimento de metas.

# O Problema de Negócio
Na base de pedidos (`PEDIDOS_ECOM`), nem todas as vendas possuem desconto aplicado, gerando campos `NULL` na coluna `desconto`. Em operações matemáticas no SQL, subtrair `NULL` de um valor bruto anula o resultado inteiro. Além disso, a tabela mistura vendas concluídas com pedidos cancelados. A gestão comercial precisa do valor líquido exato por vendedor e do status de meta (meta estipulada em R$ 2.000,00).

# A Solução
Desenvolvi uma consulta relacional unindo saneamento de nulos, filtragem, agregação e lógica condicional:

UTILIZEI: SQL, INNER JOIN, WHERE, COALESCE, SUM, GROUP BY, CASE WHEN E ORDER BY

<img width="761" height="295" alt="image" src="https://github.com/user-attachments/assets/f21a6c55-85b6-4042-b8c9-92216e5d2f1a" />
