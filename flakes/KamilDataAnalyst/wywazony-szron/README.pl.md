# Wyważony Szron

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Autor:** [@KamilDataAnalyst](https://github.com/KamilDataAnalyst)
- **Cel:** Zrobić gęsty, ale nie przytłaczający płatek z wyraźną koroną kryształków na końcach i czystszym środkiem.
- **Podejście:** Połączyłem branches i crystals przez JOIN (length * 1.25) i dokleiłem UNION ALL z crystal po odfiltrowaniu tłoku w okolicach 50–80, a na koniec CASE WHEN podbiło kryształki na końcach i zróżnicowało grubość linii.
- **Kluczowe techniki SQL:** CTE, JOIN, CASE
- **Wszystkie techniki SQL:** 3× SELECT · WHERE · 2× CASE · JOIN · CTE · UNION
- **Kształt:** 6 ramion · gałązki na ramieniu: 14 · średni kąt 46° · kryształki: 11

## Ramię z bliska

![Jedno ramię płatka: każda gałązka to jeden wiersz wyniku zapytania](arm.svg)

Każda gałązka to jeden wiersz wyniku. Liczby pod ramieniem to `position`, czyli miejsce, w którym gałązka wyrasta.

## Jak czytać płatek

- Jedna gałązka = jeden wiersz wyniku, powtórzony na wszystkich 6 ramionach.
- Miejsce na ramieniu ← `position`
- Długość gałązki ← `length`
- Kąt ← `angle`
- Grubość ← `CASE WHEN length > 40 THEN thickness * 1.3 ELS…`
- Kryształek na końcu ← `CASE WHEN position > 80 THEN size * 1.5 ELSE s…`

## Zapytanie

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

## Wynik

**Wynik i weryfikacja:** Zapytanie zwróciło 14 wierszy, każdy z kompletem pięciu kolumn liczbowych, bez NULL. position: od 14 do 92, length: od 6 do 52.5, angle: od 34° do 61°. Kryształki na końcach gałązek: 11.

<details>
<summary>Pokaż tabelę wyniku (wiersze: 14)</summary>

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

## Dane wejściowe

Trzy tabele kryształu, z których wyrósł ten płatek. Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

<details>
<summary>crystal (wiersze: 14)</summary>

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
<summary>branches (wiersze: 8)</summary>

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
<summary>crystals (wiersze: 6)</summary>

| branch_id | size | thickness |
| --- | --- | --- |
| 1 | 3 | 1.5 |
| 2 | 5 | 2 |
| 4 | 6 | 2.5 |
| 5 | 4 | 2 |
| 7 | 5 | 1.5 |
| 8 | 2 | 1 |

</details>

`data.sql` zawiera te tabele jako SQL, gotowe do wczytania w dowolnej bazie danych.

<details>
<summary>Płatek w pełnym rozmiarze</summary>

![Płatek śniegu wygenerowany z wyniku zapytania SQL](flake.svg)

</details>

---

Wyhodowany w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/) dla galerii [Snow Code Collective](https://github.com/snow-code-collective/snowflake-gallery).
