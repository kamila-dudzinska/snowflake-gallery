# Wyważony Szron

**English** | [Polski](README.pl.md)

![Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

- **Author:** [@KamilDataAnalyst](https://github.com/KamilDataAnalyst)
- **Goal:** Zrobić gęsty, ale nie przytłaczający płatek z wyraźną koroną kryształków na końcach i czystszym środkiem.
- **Approach:** Połączyłem branches i crystals przez JOIN (length * 1.25) i dokleiłem UNION ALL z crystal po odfiltrowaniu tłoku w okolicach 50–80, a na koniec CASE WHEN podbiło kryształki na końcach i zróżnicowało grubość linii.
- **Key SQL techniques:** CTE, JOIN, CASE
- **All SQL techniques:** 3× SELECT · WHERE · 2× CASE · JOIN · CTE · UNION
- **Shape:** 6 arms · 14 branches per arm · average angle 46° · 11 crystals

## The arm up close

![One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

- One branch = one result row, repeated on all 6 arms.
- Position on the arm ← `position`
- Branch length ← `length`
- Angle ← `angle`
- Thickness ← `CASE WHEN length > 40 THEN thickness * 1.3 ELS…`
- Crystal at the tip ← `CASE WHEN position > 80 THEN size * 1.5 ELSE s…`

## Query

```sql
WITH polaczone AS (
    SELECT
        b.position,
        b.length * 1.25 AS length,
        b.angle,
        c.thickness,
        c.size
    FROM branches b
    JOIN crystals c
      ON b.branch_id = c.branch_id

    UNION ALL

    SELECT
        c.position,
        c.length,
        c.angle,
        c.thickness,
        c.size
    FROM crystal c
    WHERE c.position > 20
      AND NOT (c.position BETWEEN 50 AND 80 AND c.length < 25)
)
SELECT
    position,
    length,
    angle,
    CASE
        WHEN length > 40 THEN thickness * 1.3
        ELSE thickness * 0.85
    END AS thickness,
    CASE
        WHEN position > 80 THEN size * 1.5
        ELSE size
    END AS size
FROM polaczone;
```

## Result

**Result and validation:** The query returned 14 rows, each with all five numeric columns and no NULLs. position: 14 to 92, length: 6 to 52.5, angle: 34° to 61°. Crystals at branch tips: 11.

<details>
<summary>Show the result table (14 rows)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 14 | 25 | 61 | 1.275 | 3 |
| 23 | 41.25 | 50 | 2.6 | 5 |
| 44 | 52.5 | 42 | 3.25 | 6 |
| 56 | 38.75 | 42 | 1.7 | 4 |
| 75 | 21.25 | 36 | 1.275 | 5 |
| 84 | 13.75 | 45 | 0.85 | 3 |
| 26 | 6 | 48 | 1.275 | 4 |
| 29 | 35 | 39 | 2.125 | 0 |
| 36 | 12 | 34 | 0.85 | 0 |
| 42 | 39 | 57 | 1.7 | 3 |
| 49 | 40 | 41 | 2.125 | 0 |
| 66 | 34 | 43 | 1.7 | 2 |
| 84 | 16 | 49 | 1.275 | 3 |
| 92 | 6 | 51 | 0.85 | 4.5 |

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 14 | 11 | 65 | 1 | 0 |
| 2 | crystal_02 | branch | 19 | 21 | 47 | 2 | 0 |
| 3 | crystal_03 | plate | 26 | 6 | 48 | 1.5 | 4 |
| 4 | crystal_04 | branch | 29 | 35 | 39 | 2.5 | 0 |
| 5 | crystal_05 | needle | 36 | 12 | 34 | 1 | 0 |
| 6 | crystal_06 | star | 42 | 39 | 57 | 2 | 3 |
| 7 | crystal_07 | branch | 49 | 40 | 41 | 2.5 | 0 |
| 8 | crystal_08 | plate | 57 | 9 | 46 | 1.5 | 5 |
| 9 | crystal_09 | needle | 61 | 18 | 26 | 1 | 0 |
| 10 | crystal_10 | branch | 66 | 34 | 43 | 2 | 2 |
| 11 | crystal_11 | star | 74 | 20 | 58 | 1.5 | 4 |
| 12 | crystal_12 | needle | 80 | 13 | 30 | 1 | 0 |
| 13 | crystal_13 | branch | 84 | 16 | 49 | 1.5 | 2 |
| 14 | crystal_14 | plate | 92 | 6 | 51 | 1 | 3 |

</details>

<details>
<summary>branches (8 rows)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 14 | 20 | 61 |
| 2 | 23 | 33 | 50 |
| 3 | 33 | 26 | 53 |
| 4 | 44 | 42 | 42 |
| 5 | 56 | 31 | 42 |
| 6 | 63 | 21 | 56 |
| 7 | 75 | 17 | 36 |
| 8 | 84 | 11 | 45 |

</details>

<details>
<summary>crystals (6 rows)</summary>

| branch_id | size | thickness |
| --- | --- | --- |
| 1 | 3 | 1.5 |
| 2 | 5 | 2 |
| 4 | 6 | 2.5 |
| 5 | 4 | 2 |
| 7 | 5 | 1.5 |
| 8 | 2 | 1 |

</details>

`data.sql` contains these tables as SQL, ready to load into any database.

<details>
<summary>Full-size snowflake</summary>

![Snowflake generated from a SQL query result](flake.svg)

</details>

---

Grown in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) for the [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery) gallery.
