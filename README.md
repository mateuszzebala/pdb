# Baza PBD

Baza SQL Server w Dockerze, od razu z tabelami i przykładowymi danymi.

## Jak odpalić

1. Włącz Dockera (Docker Desktop albo OrbStack).
2. Otwórz terminal w tym folderze.
3. Wpisz:

   ```bash
   docker compose up --build
   ```

4. Poczekaj na napis `[pbd] Widoki gotowe`.
   Za pierwszym razem trwa to dłużej, bo pobiera się SQL Server.

## Jak się połączyć (DataGrip, SSMS itp.)

| Pole | Wartość |
|---|---|
| Host | `localhost` |
| Port | `1433` |
| Użytkownik | `sa` |
| Hasło | `Pbd_Lokalne_2026` |
| Baza | `PBD` |

Jeśli program marudzi na certyfikat, zaznacz "Trust server certificate".

## Jak wyłączyć

Wciśnij `Ctrl + C` w terminalu. Dane zostają.
Następnym razem wystarczy `docker compose up`.

## Jak zacząć od nowa

Potrzebne np. po zmianie plików w `src`.
**Uwaga: kasuje bazę i wszystko, co w niej dopisano.**

```bash
docker compose down -v
docker compose up --build
```

## Coś nie działa?

- **Port 1433 jest zajęty:** wpisz `MSSQL_PORT=1434 docker compose up --build` i łącz się przez port `1434`.
- **Mac z procesorem M1 lub nowszym:** w Docker Desktop włącz w ustawieniach opcję Rosetta.
- **Błąd przy imporcie:** szukaj w terminalu linii `[pbd] BŁĄD`, szczegóły są tuż nad nią.

## Co jest w folderze

- `src/schema.sql` - tabele
- `src/data.sql` - przykładowe dane
- `src/views.sql` - widoki, wczytywane przy każdym starcie. Po zmianie wystarczy `docker compose up --build`, bez kasowania bazy
