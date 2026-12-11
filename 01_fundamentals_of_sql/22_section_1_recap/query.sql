/*

Esse é o **recap (revisão geral)** do curso de SQL da Scrimba.

# **SQL — Revisão geral dos conceitos**

## **1. SELECT e FROM — Consultar dados**

Usados para **selecionar e recuperar registros de uma tabela**.

- `SELECT` → define quais colunas queremos visualizar.
- `FROM` → indica de qual tabela os dados serão consultados.

```
SELECT brand, model, year
FROM cars;
```

Mostra a marca, o modelo e o ano dos carros.

## **2. WHERE — Filtrar registros**

O `WHERE` permite criar **condições para filtrar as linhas** de uma tabela.

```
SELECT *
FROM cars
WHERE color = 'black';
```

Retorna apenas carros pretos.

## **3. CONDITIONS — Condições**

São regras utilizadas principalmente dentro da cláusula `WHERE` para determinar quais registros devem ser retornados.

### **Equality and Comparison — Igualdade e comparação**

Permitem comparar valores numéricos e textos.

| Operador     | Significado    |
| ------------ | -------------- |
| `=`          | Igual          |
| `<>` ou `!=` | Diferente      |
| `>`          | Maior          |
| `<`          | Menor          |
| `>=`         | Maior ou igual |
| `<=`         | Menor ou igual |

Exemplo:

```
SELECT *
FROM cars
WHERE price > 30000;
```

### **LIKE — Correspondência parcial**

`LIKE` procura **padrões em textos**.

```
SELECT *
FROM cars
WHERE brand LIKE 'F%';
```

Retorna marcas que começam com `F`.

O `%` representa zero ou mais caracteres.

## **4. Combining Conditions — Combinar condições**

Utilizamos operadores lógicos para combinar diferentes condições.

**AND:** todas as condições precisam ser verdadeiras.

```
SELECT *
FROM cars
WHERE color = 'black'
    AND year > 2020;
```

**OR:** pelo menos uma condição precisa ser verdadeira.

```
SELECT *
FROM cars
WHERE brand = 'Ford'
    OR brand = 'Toyota';
```

**NOT:** nega uma condição.

```
SELECT *
FROM cars
WHERE NOT color = 'black';
```

## **5. BETWEEN e IN — Filtrar intervalos e listas**

**BETWEEN:** seleciona valores dentro de um intervalo, incluindo os limites.

```
SELECT *
FROM cars
WHERE price BETWEEN 20000 AND 50000;
```

**IN:** verifica se um valor está dentro de uma lista de possibilidades.

```
SELECT *
FROM cars
WHERE brand IN ('Ford', 'BMW', 'Toyota');
```

## **6. ORDER BY — Ordenar resultados**

`ORDER BY` organiza os registros retornados por uma consulta.

- `ASC` → ordem crescente (padrão).
- `DESC` → ordem decrescente.

```
SELECT *
FROM cars
ORDER BY price DESC;
```

Mostra os carros do maior preço para o menor.

**LIMIT:** limita a quantidade de registros retornados.

```
SELECT *
FROM cars
ORDER BY year ASC
LIMIT 5;
```

Mostra os cinco carros mais antigos.

## **7. Aggregating — Agregação de dados**

**Aggregation** significa resumir dados por meio de funções de agregação, podendo calcular um resultado geral ou resultados para cada grupo.

| Função    | O que faz                            |
| --------- | ------------------------------------ |
| `COUNT()` | Conta registros ou valores não nulos |
| `SUM()`   | Soma valores                         |
| `AVG()`   | Calcula a média                      |
| `MAX()`   | Retorna o maior valor                |
| `MIN()`   | Retorna o menor valor                |

Exemplo:

```
SELECT COUNT(*) AS total_cars
FROM cars;
```

Conta quantos carros existem na tabela.

### **GROUP BY — Agrupar registros**

Agrupa linhas que possuem valores iguais em uma coluna, permitindo realizar cálculos para cada grupo.

```
SELECT brand, COUNT(*) AS car_count
FROM cars
GROUP BY brand;
```

Conta quantos carros existem de cada marca.

### **HAVING — Filtrar grupos**

Filtra os resultados criados pelo `GROUP BY`.

```
SELECT brand, COUNT(*) AS car_count
FROM cars
GROUP BY brand
HAVING COUNT(*) > 2;
```

Mostra apenas marcas com mais de dois carros.

**Diferença importante:**

- `WHERE` → filtra registros antes do agrupamento.
- `HAVING` → filtra grupos depois do agrupamento.

### **FLOOR e CEILING — Arredondamento**

- `FLOOR()` → arredonda para baixo.
- `CEILING()` → arredonda para cima.

```
SELECT FLOOR(AVG(price))
FROM cars;
```

Calcula a média dos preços e arredonda para baixo.

## **8. INSERT INTO — Adicionar registros**

`INSERT INTO` adiciona novos registros a uma tabela.

```
INSERT INTO cars (
    brand, model, year
) VALUES (
    'Ford', 'Mustang', 2020
);
```

## **9. UPDATE — Atualizar registros**

`UPDATE` modifica dados que já existem em uma tabela.

```
UPDATE cars
SET sold = TRUE
WHERE brand = 'Ford';
```

Altera o valor de `sold` para verdadeiro nos carros da marca Ford.

## **10. DELETE — Excluir registros**

`DELETE` remove registros de uma tabela.

```
DELETE FROM cars
WHERE condition = 0;
```

Exclui os carros cuja condição seja igual a zero.

**Atenção:** `UPDATE` e `DELETE` sem `WHERE` podem alterar ou excluir todos os registros da tabela.

## **Estrutura geral de uma consulta SQL**

Este é um modelo importante para memorizar:

```
SELECT
    coluna1,
    coluna2,
    COUNT(*) AS total
FROM tabela
WHERE condição
GROUP BY coluna1, coluna2
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 5;
```

Nem todas essas cláusulas são obrigatórias. Você utiliza apenas as necessárias para resolver o problema.

## **Resumo final para memorizar**

| Comando             | Função                          |
| ------------------- | ------------------------------- |
| `SELECT`            | Selecionar informações          |
| `FROM`              | Indicar a tabela                |
| `WHERE`             | Filtrar registros               |
| `AND / OR / NOT`    | Combinar ou negar condições     |
| `LIKE`              | Procurar padrões em textos      |
| `BETWEEN`           | Filtrar intervalos              |
| `IN`                | Comparar com uma lista          |
| `ORDER BY`          | Ordenar resultados              |
| `LIMIT`             | Limitar registros               |
| `COUNT / SUM / AVG` | Contar, somar e calcular médias |
| `MAX / MIN`         | Encontrar maior e menor valor   |
| `GROUP BY`          | Agrupar registros               |
| `HAVING`            | Filtrar grupos                  |
| `INSERT INTO`       | Adicionar registros             |
| `UPDATE`            | Alterar registros               |
| `DELETE`            | Excluir registros               |

Uma forma de entender tudo isso é lembrar que o SQL permite fazer duas grandes coisas: **consultar informações** e **manipular informações**.




*/