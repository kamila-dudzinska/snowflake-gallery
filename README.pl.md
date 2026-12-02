# Snow Code Collective

[English](README.md) | **Polski**

Wspólny projekt SQL. Każde zapytanie wyhodowuje inny płatek śniegu.

Każdy płatek w tej galerii zaczął się od jednego `SELECT`-a napisanego w [Kodzie Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/).
Każdy wiersz wyniku staje się jedną gałązką, więc kształt płatka to kształt danych.
Bez rysowania, tylko SQL.

## Galeria

<!-- gallery:start -->
### Najnowszy płatek

<a href="flakes/KamilDataAnalyst/wywazony-szron/README.pl.md"><img src="flakes/KamilDataAnalyst/wywazony-szron/hero.svg" width="760" alt="Wyważony Szron"></a>

### Wszystkie płatki (4)

<table>
<tr><td align="center" valign="top" width="25%"><a href="flakes/KamilDataAnalyst/wywazony-szron/README.pl.md"><img src="flakes/KamilDataAnalyst/wywazony-szron/flake.svg" width="160" alt="Wyważony Szron"></a><br><b>Wyważony Szron</b><br><a href="https://github.com/KamilDataAnalyst">@KamilDataAnalyst</a></td><td align="center" valign="top" width="25%"><a href="flakes/dawidrcj/lodowa-siec/README.pl.md"><img src="flakes/dawidrcj/lodowa-siec/flake.svg" width="160" alt="Lodowa sieć"></a><br><b>Lodowa sieć</b><br><a href="https://github.com/dawidrcj">@dawidrcj</a></td><td align="center" valign="top" width="25%"><a href="flakes/Waderlla/nested-stars/README.pl.md"><img src="flakes/Waderlla/nested-stars/flake.svg" width="160" alt="Nested stars"></a><br><b>Nested stars</b><br><sub>Gwiazdy w gwieździe</sub><br><a href="https://github.com/Waderlla">@Waderlla</a></td><td align="center" valign="top" width="25%"><a href="flakes/Waderlla/starry-dendrite/README.pl.md"><img src="flakes/Waderlla/starry-dendrite/flake.svg" width="160" alt="Starry dendrite"></a><br><b>Starry dendrite</b><br><sub>Gwiaździsty dendryt</sub><br><a href="https://github.com/Waderlla">@Waderlla</a></td></tr>
</table>
<!-- gallery:end -->

Galeria aktualizuje się sama po każdym przyjętym Pull Requeście.

## Jak to działa

1. Zbuduj płatek w Kodzie Śniegu i pobierz paczkę na GitHub.
2. Zrób fork tego repozytorium.
3. Dodaj folder płatka: `flakes/<twój-login-github>/<nazwa-płatka>/`. Możesz mieć do 3 płatków.
4. Otwórz Pull Request. Sprawdzam każdy płatek i dołączam go do galerii.

Szczegóły są w [CONTRIBUTING.pl.md](CONTRIBUTING.pl.md).

## Układ repozytorium

```
flakes/
  <login-github>/
    <nazwa-płatka>/
      README.md      tytuł, pomysł, decyzja w SQL, legenda oraz tabela wyniku (po angielsku)
      README.pl.md   to samo po polsku
      hero.svg       karta-okładka z tytułem oraz najważniejszymi liczbami
      flake.svg      płatek
      arm.svg        jedno ramię z bliska: każda gałązka to jeden wiersz wyniku
      flake.sql      zapytanie
      data.sql       tabele wejściowe, z których wyrósł płatek
```

## Tabele wejściowe

Każdy płatek wyrasta z trzech małych tabel:

| Tabela | Kolumny |
|---|---|
| `crystal` | `id`, `part`, `type`, `position`, `length`, `angle`, `thickness`, `size` |
| `branches` | `branch_id`, `position`, `length`, `angle` |
| `crystals` | `branch_id`, `size`, `thickness` |

Każda osoba w Kodzie Śniegu dostaje lekko inne wartości, dlatego folder każdego płatka ma własny `data.sql`.

Każdy płatek należy do osoby, która go stworzyła.
