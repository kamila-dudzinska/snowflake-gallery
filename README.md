# Snow Code Collective

**English** | [Polski](README.pl.md)

A community SQL project. Every query grows a unique snowflake.

Each flake in this gallery started as a single `SELECT` written in [Kod Śniegu](https://olgamironczuk.pl/projekty/kod-sniegu/).
Every row of the result becomes one branch, so the shape of the flake is the shape of the data.
No drawing, only SQL.

## Gallery

<!-- gallery:start -->
### Newest flake

<a href="flakes/KamilDataAnalyst/wywazony-szron/"><img src="flakes/KamilDataAnalyst/wywazony-szron/hero.svg" width="760" alt="Wyważony Szron"></a>

### All flakes (4)

<table>
<tr><td align="center" valign="top" width="25%"><a href="flakes/KamilDataAnalyst/wywazony-szron/"><img src="flakes/KamilDataAnalyst/wywazony-szron/flake.svg" width="160" alt="Wyważony Szron"></a><br><b>Wyważony Szron</b><br><a href="https://github.com/KamilDataAnalyst">@KamilDataAnalyst</a></td><td align="center" valign="top" width="25%"><a href="flakes/dawidrcj/lodowa-siec/"><img src="flakes/dawidrcj/lodowa-siec/flake.svg" width="160" alt="Lodowa sieć"></a><br><b>Lodowa sieć</b><br><a href="https://github.com/dawidrcj">@dawidrcj</a></td><td align="center" valign="top" width="25%"><a href="flakes/Waderlla/nested-stars/"><img src="flakes/Waderlla/nested-stars/flake.svg" width="160" alt="Nested stars"></a><br><b>Nested stars</b><br><sub>Gwiazdy w gwieździe</sub><br><a href="https://github.com/Waderlla">@Waderlla</a></td><td align="center" valign="top" width="25%"><a href="flakes/Waderlla/starry-dendrite/"><img src="flakes/Waderlla/starry-dendrite/flake.svg" width="160" alt="Starry dendrite"></a><br><b>Starry dendrite</b><br><sub>Gwiaździsty dendryt</sub><br><a href="https://github.com/Waderlla">@Waderlla</a></td></tr>
</table>
<!-- gallery:end -->

The gallery updates itself after every merged pull request.

## How it works

1. Build your flake in Kod Śniegu and download the GitHub package.
2. Fork this repository.
3. Add your flake folder: `flakes/<your-github-login>/<flake-name>/`. You can have up to 3 flakes.
4. Open a pull request. I review every flake and merge it into the gallery.

The details are in [CONTRIBUTING.md](CONTRIBUTING.md).

## Repository layout

```
flakes/
  <github-login>/
    <flake-name>/
      README.md      title, idea, SQL decision, legend and the result table
      README.pl.md   the same in Polish
      hero.svg       cover card with the title and key numbers
      flake.svg      the snowflake
      arm.svg        one arm up close: every branch is one result row
      flake.sql      the query
      data.sql       the input tables this flake was grown from
```

## Input tables

Every flake is grown from three small tables:

| Table | Columns |
|---|---|
| `crystal` | `id`, `part`, `type`, `position`, `length`, `angle`, `thickness`, `size` |
| `branches` | `branch_id`, `position`, `length`, `angle` |
| `crystals` | `branch_id`, `size`, `thickness` |

Each Kod Śniegu user gets slightly different values, so every flake folder keeps its own `data.sql`.

Each flake belongs to its author.
