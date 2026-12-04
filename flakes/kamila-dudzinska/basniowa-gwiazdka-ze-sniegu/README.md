# *** Baśniowa gwiazdka ze śniegu ***

**English** | [Polski](README.pl.md)

![Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

- **Author:** [@kamila-dudzinska](https://github.com/kamila-dudzinska)
- **Goal:** A fairy-tale snowflake with a star in the centre and crystals at the tips.
- **Approach:** A fairy-tale snowflake with a star in the center and crystals at the tips. Approach: Approach: CASE – the longer the branch, the narrower the angle, up to a length of 25. To create the star, the longest lines have to open up again, so the last part of the condition is ELSE 50 – the same angle as for the shortest lines. LAG() OVER places each branch at the spot of its predecessor, ordered by crystal thickness. JOIN with the crystals table adds crystals at the tips – a soft finishing touch.
- **Key SQL techniques:** window functions LAG() OVER, JOIN, CASE, ORDER BY, COALESCE
- **All SQL techniques:** SELECT · 2× ORDER BY · 2× CASE · JOIN · window functions
- **Shape:** 6 arms · 6 branches per arm · average angle 43° · 6 crystals

## The arm up close

![One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

- One branch = one result row, repeated on all 6 arms.
- Position on the arm ← `COALESCE(LAG(b.position) OVER (ORDER BY c.thic…`
- Branch length ← `length`
- Angle ← `CASE WHEN b.length < 15 THEN 50 WHEN b.length …`
- Thickness ← `thickness`
- Crystal at the tip ← `CASE WHEN c.size = 1 THEN 1 WHEN c.size = 2 TH…`

## Query

```sql
SELECT
COALESCE(LAG(b.position) OVER (ORDER BY c.thickness, b.branch_id), 0) AS position, 
b.length,
CASE 
WHEN b.length < 15 THEN 50
WHEN b.length < 20 THEN 30 
WHEN b.length < 25 THEN 20
ELSE 50 END AS angle, 
c.thickness,
CASE 
WHEN c.size = 1 THEN 1
WHEN c.size = 2 THEN 3 
ELSE 5 END AS size
FROM branches b 
JOIN crystals c ON b.branch_id = c.branch_id
ORDER BY position, b.length DESC;
```

## Result

**Result and validation:** The query returned 6 rows, each with all five numeric columns and no NULLs. position: 0 to 84, length: 11 to 34, angle: 30° to 50°. Crystals at branch tips: 6.

<details>
<summary>Show the result table (6 rows)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 0 | 11 | 50 | 1 | 3 |
| 15 | 18 | 30 | 1.5 | 5 |
| 25 | 30 | 50 | 2 | 5 |
| 55 | 34 | 50 | 2.5 | 5 |
| 76 | 30 | 50 | 2 | 5 |
| 84 | 18 | 30 | 1.5 | 5 |

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 11 | 11 | 65 | 1 | 0 |
| 2 | crystal_02 | branch | 17 | 22 | 42 | 2 | 0 |
| 3 | crystal_03 | plate | 24 | 7 | 50 | 1.5 | 4 |
| 4 | crystal_04 | branch | 32 | 39 | 39 | 2.5 | 0 |
| 5 | crystal_05 | needle | 38 | 15 | 30 | 1 | 0 |
| 6 | crystal_06 | star | 43 | 39 | 50 | 2 | 3 |
| 7 | crystal_07 | branch | 50 | 42 | 41 | 2.5 | 0 |
| 8 | crystal_08 | plate | 55 | 7 | 41 | 1.5 | 5 |
| 9 | crystal_09 | needle | 63 | 17 | 28 | 1 | 0 |
| 10 | crystal_10 | branch | 69 | 41 | 40 | 2 | 2 |
| 11 | crystal_11 | star | 75 | 24 | 60 | 1.5 | 4 |
| 12 | crystal_12 | needle | 78 | 12 | 34 | 1 | 0 |
| 13 | crystal_13 | branch | 87 | 17 | 50 | 1.5 | 2 |
| 14 | crystal_14 | plate | 92 | 5 | 51 | 1 | 3 |

</details>

<details>
<summary>branches (8 rows)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 15 | 18 | 57 |
| 2 | 25 | 30 | 40 |
| 3 | 36 | 28 | 52 |
| 4 | 46 | 34 | 37 |
| 5 | 55 | 30 | 46 |
| 6 | 65 | 24 | 54 |
| 7 | 76 | 18 | 30 |
| 8 | 84 | 11 | 47 |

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
