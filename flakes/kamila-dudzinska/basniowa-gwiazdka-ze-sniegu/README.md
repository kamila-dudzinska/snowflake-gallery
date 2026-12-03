# \*\*\* Fairy-tale Snow Star \*\*\*

**English** | [Polski](README.pl.md)

!\[Cover card: the snowflake with its title and key numbers](hero.svg)

## At a glance

* **Author:** [@kamila-dudzinska](https://github.com/kamila-dudzinska)
* **Goal:** Goal: A fairy-tale snowflake with a star in the center and crystals at the tips.
* **Approach:** Approach: CASE – the longer the branch, the narrower the angle, up to a length of 25. To create the star, the longest lines have to open up again, so the last part of the condition is ELSE 50 – the same angle as for the shortest lines. LAG() OVER places each branch at the spot of its predecessor, ordered by crystal thickness. JOIN with the crystals table adds crystals at the tips – a soft finishing touch.**Key SQL techniques:** window functions LAG() OVER, JOIN, CASE
* **All SQL techniques:** SELECT · 2× ORDER BY · 2× CASE · JOIN · window functions
* **Shape:** 6 arms · 6 branches per arm · average angle 42° · 6 crystals

## The arm up close

!\[One arm of the snowflake: every branch is one row of the query result](arm.svg)

Every branch is one row of the result. The numbers under the arm are `position`, the spot where the branch grows.

## How to read the flake

* One branch = one result row, repeated on all 6 arms.
* Position on the arm ← `COALESCE(LAG(b.position) OVER (ORDER BY c.thic…`
* Branch length ← `length`
* Angle ← `CASE WHEN b.length < 15 THEN 50 WHEN b.length …`
* Thickness ← `thickness`
* Crystal at the tip ← `CASE WHEN c.size = 1 THEN 1 WHEN c.size = 2 TH…`

## Query

```sql
SELECT 
b.position,
b.length,
CASE 
    WHEN b.length < 15 THEN 50
    WHEN b.length < 20 THEN 30
    WHEN b.length < 25 THEN 20 
    ELSE 50 END AS angle,
CASE 
    WHEN c.size = 1 THEN 1
    WHEN c.size = 2 THEN 3 
    ELSE 5 END AS size,
c.thickness,
COALESCE(LAG(b.position) OVER (ORDER BY c.thickness), 0) AS position
FROM branches b
JOIN crystals c ON b.branch\_id = c.branch\_id
ORDER BY position, b.length DESC;
```

## Result

**Result and validation:** The query returned 6 rows, each with all five numeric columns and no NULLs. position: 14 to 87, length: 11 to 35, angle: 20° to 50°. Crystals at branch tips: 6.

<details>
<summary>Show the result table (6 rows)</summary>

|position|length|angle|size|thickness|position|
|-|-|-|-|-|-|
|87|11|50|3|1|0|
|74|18|30|5|1.5|14|
|56|31|50|5|2|25|
|47|35|50|5|2.5|56|
|25|31|50|5|2|74|
|14|21|20|5|1.5|87|

</details>

## Input data

The three crystal tables this flake grew from. Every Kod Śniegu user gets slightly different values, so each flake keeps its own copy.

<details>
<summary>crystal (14 rows)</summary>

|id|part|type|position|length|angle|thickness|size|
|-|-|-|-|-|-|-|-|
|1|crystal\_01|needle|13|11|57|1|0|
|2|crystal\_02|branch|19|23|41|2|0|
|3|crystal\_03|plate|25|6|51|1.5|4|
|4|crystal\_04|branch|30|43|40|2.5|0|
|5|crystal\_05|needle|39|13|25|1|0|
|6|crystal\_06|star|44|39|57|2|3|
|7|crystal\_07|branch|49|42|37|2.5|0|
|8|crystal\_08|plate|57|8|43|1.5|5|
|9|crystal\_09|needle|63|18|24|1|0|
|10|crystal\_10|branch|67|35|45|2|2|
|11|crystal\_11|star|74|19|62|1.5|4|
|12|crystal\_12|needle|78|13|32|1|0|
|13|crystal\_13|branch|84|16|44|1.5|2|
|14|crystal\_14|plate|91|5|51|1|3|

</details>

<details>
<summary>branches (8 rows)</summary>

|branch\_id|position|length|angle|
|-|-|-|-|
|1|14|21|60|
|2|25|31|44|
|3|34|23|55|
|4|47|35|37|
|5|56|31|43|
|6|67|23|57|
|7|74|18|37|
|8|87|11|50|

</details>

<details>
<summary>crystals (6 rows)</summary>

|branch\_id|size|thickness|
|-|-|-|
|1|3|1.5|
|2|5|2|
|4|6|2.5|
|5|4|2|
|7|5|1.5|
|8|2|1|

</details>

`data.sql` contains these tables as SQL, ready to load into any database.

<details>
<summary>Full-size snowflake</summary>

!\[Snowflake generated from a SQL query result](flake.svg)

</details>

\---

Grown in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) for the [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery) gallery.

