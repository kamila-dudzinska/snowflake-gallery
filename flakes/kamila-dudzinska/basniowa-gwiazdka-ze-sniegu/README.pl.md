# *** Baśniowa gwiazdka ze śniegu ***

[English](README.md) | **Polski**

![Karta-okładka: płatek z tytułem oraz najważniejszymi liczbami](hero.svg)

## W skrócie

- **Autor:** [@kamila-dudzinska](https://github.com/kamila-dudzinska)
- **Cel:** Baśniowy płatek z gwiazdką w środku i kryształkami na końcach.
- **Podejście:** CASE – im dłuższa gałązka, tym węższy kąt, aż do długości 25. Aby stworzyć gwiazdkę, najdłuższe linie trzeba znów rozchylić, więc druga część warunku to ELSE 50 – ten sam kąt co przy najkrótszych liniach. LAG() OVER ustawia każdą gałązkę na miejscu poprzedniczki według grubości kryształka. JOIN z tabelą crystals dodaje kryształki na końcach – miękkie wykończenie.
- **Kluczowe techniki SQL:** funkcje okna LAG() OVER, JOIN, CASE
- **Wszystkie techniki SQL:** SELECT · 2× ORDER BY · 2× CASE · JOIN · funkcje okna
- **Kształt:** 6 ramion · gałązki na ramieniu: 6 · średni kąt 42° · kryształki: 6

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
JOIN crystals c ON b.branch_id = c.branch_id
ORDER BY position, b.length DESC;
```

## Wynik

**Wynik i weryfikacja:** Zapytanie zwróciło 6 wierszy, każdy z kompletem pięciu kolumn liczbowych, bez NULL. position: od 14 do 87, length: od 11 do 35, angle: od 20° do 50°. Kryształki na końcach gałązek: 6.

<details>
<summary>Pokaż tabelę wyniku (wiersze: 6)</summary>

| position | length | angle | size | thickness | position |
| --- | --- | --- | --- | --- | --- |
| 87 | 11 | 50 | 3 | 1 | 0 |
| 74 | 18 | 30 | 5 | 1.5 | 14 |
| 56 | 31 | 50 | 5 | 2 | 25 |
| 47 | 35 | 50 | 5 | 2.5 | 56 |
| 25 | 31 | 50 | 5 | 2 | 74 |
| 14 | 21 | 20 | 5 | 1.5 | 87 |

</details>

## Dane wejściowe

Trzy tabele kryształu, z których wyrósł ten płatek. Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego każdy płatek ma własną kopię.

<details>
<summary>crystal (wiersze: 14)</summary>

| id | part | type | position | length | angle | thickness | size |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | crystal_01 | needle | 13 | 11 | 57 | 1 | 0 |
| 2 | crystal_02 | branch | 19 | 23 | 41 | 2 | 0 |
| 3 | crystal_03 | plate | 25 | 6 | 51 | 1.5 | 4 |
| 4 | crystal_04 | branch | 30 | 43 | 40 | 2.5 | 0 |
| 5 | crystal_05 | needle | 39 | 13 | 25 | 1 | 0 |
| 6 | crystal_06 | star | 44 | 39 | 57 | 2 | 3 |
| 7 | crystal_07 | branch | 49 | 42 | 37 | 2.5 | 0 |
| 8 | crystal_08 | plate | 57 | 8 | 43 | 1.5 | 5 |
| 9 | crystal_09 | needle | 63 | 18 | 24 | 1 | 0 |
| 10 | crystal_10 | branch | 67 | 35 | 45 | 2 | 2 |
| 11 | crystal_11 | star | 74 | 19 | 62 | 1.5 | 4 |
| 12 | crystal_12 | needle | 78 | 13 | 32 | 1 | 0 |
| 13 | crystal_13 | branch | 84 | 16 | 44 | 1.5 | 2 |
| 14 | crystal_14 | plate | 91 | 5 | 51 | 1 | 3 |

</details>

<details>
<summary>branches (wiersze: 8)</summary>

| branch_id | position | length | angle |
| --- | --- | --- | --- |
| 1 | 14 | 21 | 60 |
| 2 | 25 | 31 | 44 |
| 3 | 34 | 23 | 55 |
| 4 | 47 | 35 | 37 |
| 5 | 56 | 31 | 43 |
| 6 | 67 | 23 | 57 |
| 7 | 74 | 18 | 37 |
| 8 | 87 | 11 | 50 |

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
