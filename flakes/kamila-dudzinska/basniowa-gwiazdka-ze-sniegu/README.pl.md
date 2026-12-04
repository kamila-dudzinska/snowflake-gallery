# *** Baśniowa gwiazdka ze śniegu ***

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Autor:** [@kamila-dudzinska](https://github.com/kamila-dudzinska)
- **Cel:** Baśniowy płatek z gwiazdką w środku i kryształkami na końcach.
- **Podejście:** CASE – im dłuższa gałązka, tym węższy kąt, aż do długości 25. Aby stworzyć gwiazdkę, najdłuższe linie trzeba znów rozchylić, więc druga część warunku to ELSE 50 – ten sam kąt co przy najkrótszych liniach. LAG() OVER ustawia każdą gałązkę na miejscu poprzedniczki według grubości kryształka. JOIN z tabelą crystals dodaje kryształki na końcach – miękkie wykończenie.
- **Kluczowe techniki SQL:** funkcje okna LAG() OVER, JOIN, CASE, ORDER BY, COALESCE
- **Wszystkie techniki SQL:** SELECT · 2× ORDER BY · 2× CASE · JOIN · funkcje okna
- **Kształt:** 6 ramion · gałązki na ramieniu: 6 · średni kąt 43° · kryształki: 6

## Ramię z bliska

![Jedno ramię płatka: każda gałązka to jeden wiersz wyniku zapytania](arm.svg)

Każda gałązka to jeden wiersz wyniku. Liczby pod ramieniem to `position`, czyli miejsce, w którym gałązka wyrasta.

## Jak czytać płatek

- Jedna gałązka = jeden wiersz wyniku, powtórzony na wszystkich 6 ramionach.
- Miejsce na ramieniu ← `COALESCE(LAG(b.position) OVER (ORDER BY c.thic…`
- Długość gałązki ← `length`
- Kąt ← `CASE WHEN b.length < 15 THEN 50 WHEN b.length …`
- Grubość ← `thickness`
- Kryształek na końcu ← `CASE WHEN c.size = 1 THEN 1 WHEN c.size = 2 TH…`

## Zapytanie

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

## Wynik

**Wynik i weryfikacja:** Zapytanie zwróciło 6 wierszy, każdy z kompletem pięciu kolumn liczbowych, bez NULL. position: od 0 do 84, length: od 11 do 34, angle: od 30° do 50°. Kryształki na końcach gałązek: 6.

<details>
<summary>Pokaż tabelę wyniku (wiersze: 6)</summary>

| position | length | angle | thickness | size |
| --- | --- | --- | --- | --- |
| 0 | 11 | 50 | 1 | 3 |
| 15 | 18 | 30 | 1.5 | 5 |
| 25 | 30 | 50 | 2 | 5 |
| 55 | 34 | 50 | 2.5 | 5 |
| 76 | 30 | 50 | 2 | 5 |
| 84 | 18 | 30 | 1.5 | 5 |

</details>

## Dane wejściowe

Trzy tabele kryształu, z których wyrósł ten płatek. Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

<details>
<summary>crystal (wiersze: 14)</summary>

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
<summary>branches (wiersze: 8)</summary>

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
