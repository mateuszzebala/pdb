# Opis tabel bazy danych – Projekt PBD

## Spis tabel i oznaczenia

| Obszar | Tabele |
| --- | --- |
| Klienci i lokalizacje | Customers, Individuals, Companies, Cities, Countries |
| Pracownicy i czas pracy | Employees, EmployeePositions, EmployeeStatuses, AbsenceTypes, EmployeeAbsences, WorkCalendar, EmployeeSchedules |
| Produkty, ceny i VAT | Products, ProductCategories, ProductCategoryVatRates, ProductPrices, ProductDetails |
| Zamówienia klientów | Orders, OrderDetails, OrderStatuses, OrderStatusTypes, PaymentMethods |
| Części i dostawcy | Parts, PartCategories, PartUnits, Suppliers, PartSupplies, PartOrders |
| Produkcja | ProductionOrders, ProductionAllocations, ProductionOrderStatuses, ProductionOrderStatusTypes |
| Stany magazynowe | PartsStockBalances, ProductStockBalances |

- **PK** – klucz główny, **FK → Tabela** – klucz obcy, **UNIQUE** – wartość niepowtarzalna, **CHECK** – warunek logiczny, **DEFAULT** – wartość domyślna.
- **IDENTITY(1,1)** – wartość nadawana automatycznie, od 1 co 1.
- **Niepusty tekst** – warunek `LEN(TRIM(pole)) > 0`: tekst nie może być pusty ani złożony z samych spacji.
- **Jeden otwarty wpis** – skutek `UNIQUE` obejmującego datę końcową. SQL Server traktuje wartości NULL w `UNIQUE` jako równe, więc dopuszcza tylko jeden wiersz bez daty końcowej.
- Klucz obcy bez podanej reguły ma domyślne `NO ACTION`: nie można usunąć ani zmienić klucza rekordu, do którego coś się odwołuje.

## Klienci i lokalizacje

### Customers

Wspólne dane wszystkich klientów. Dane właściwe dla osoby prywatnej lub firmy są w tabelach Individuals i Companies.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CustomerID | INT | Identyfikator klienta | PK, NOT NULL, IDENTITY(1,1) |
| Email | NVARCHAR(255) | Adres e-mail klienta | NOT NULL, UNIQUE; CHECK: niepusty tekst; CHECK: format `%_@_%._%` (znak przed @, znak po @, kropka i znak po niej) oraz brak spacji |
| Phone | NVARCHAR(20) | Numer telefonu | NOT NULL, UNIQUE; CHECK: długość od 8 do 16 znaków |
| Address | NVARCHAR(200) | Adres klienta (np. ulica i numer) | NOT NULL |
| CityID | INT | Miasto klienta | NOT NULL, FK → Cities |
| PostalCode | NVARCHAR(10) | Kod pocztowy | NOT NULL |

### Individuals

Klienci będący osobami prywatnymi (relacja 1:1 z Customers).

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CustomerID | INT | Identyfikator klienta | PK, NOT NULL, FK → Customers (ON DELETE CASCADE) |
| FirstName | NVARCHAR(50) | Imię | NOT NULL; CHECK: niepusty tekst |
| LastName | NVARCHAR(50) | Nazwisko | NOT NULL; CHECK: niepusty tekst |

### Companies

Klienci będący firmami (relacja 1:1 z Customers).

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CustomerID | INT | Identyfikator klienta | PK, NOT NULL, FK → Customers (ON DELETE CASCADE) |
| CompanyName | NVARCHAR(150) | Nazwa firmy | NOT NULL; CHECK: niepusty tekst |
| NIP | CHAR(10) | Numer identyfikacji podatkowej | NOT NULL, UNIQUE |

### Cities

Słownik miast.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CityID | INT | Identyfikator miasta | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(100) | Nazwa miasta | NOT NULL; CHECK: niepusty tekst |
| CountryID | INT | Kraj, w którym leży miasto | NOT NULL, FK → Countries |

### Countries

Słownik krajów.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CountryID | INT | Identyfikator kraju | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(100) | Nazwa kraju | NOT NULL, UNIQUE; CHECK: niepusty tekst |

## Pracownicy i czas pracy

### Employees

Podstawowe dane pracowników. Stanowisko i wynagrodzenie są w EmployeeStatuses.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| EmployeeID | INT | Identyfikator pracownika | PK, NOT NULL, IDENTITY(1,1) |
| FirstName | NVARCHAR(50) | Imię | NOT NULL; CHECK: niepusty tekst |
| LastName | NVARCHAR(50) | Nazwisko | NOT NULL; CHECK: niepusty tekst |

### EmployeePositions

Słownik stanowisk z wynagrodzeniem bazowym.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PositionID | SMALLINT | Identyfikator stanowiska | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(50) | Nazwa stanowiska | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| BaseSalary | DECIMAL(5,2) | Bazowa stawka na stanowisku | NOT NULL; CHECK: większa od 0 |

### EmployeeStatuses

Historia zatrudnienia: stanowisko i stawka pracownika w danym okresie.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| EmployeeID | INT | Pracownik, którego dotyczy wpis | Część PK, NOT NULL, FK → Employees |
| PositionID | SMALLINT | Stanowisko w danym okresie | NOT NULL, FK → EmployeePositions |
| Salary | DECIMAL(5,2) | Stawka pracownika w danym okresie | NOT NULL; CHECK: większa od 0 |
| ValidFrom | DATETIME2 | Początek obowiązywania wpisu | Część PK, NOT NULL, DEFAULT SYSDATETIME() |
| ValidTo | DATETIME2 | Koniec obowiązywania; NULL = wpis bieżący | NULL dozwolony; CHECK: NULL lub późniejsza niż ValidFrom |
| IsActive | BIT | Czy pracownik jest aktywny (1 = tak, 0 = nie) | NOT NULL, DEFAULT 1 |

Warunki wielokolumnowe: PK (EmployeeID, ValidFrom); UNIQUE (EmployeeID, ValidTo), czyli jeden otwarty wpis na pracownika.

### AbsenceTypes

Słownik rodzajów nieobecności.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| AbsenceTypeID | INT | Identyfikator rodzaju nieobecności | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(50) | Nazwa rodzaju nieobecności | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| PayPercent | DECIMAL(5,2) | Procent wynagrodzenia wypłacany za czas nieobecności | NOT NULL; CHECK: od 0 do 100 włącznie |

### EmployeeAbsences

Rejestr nieobecności pracowników.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| AbsenceID | INT | Identyfikator nieobecności | PK, NOT NULL, IDENTITY(1,1) |
| EmployeeID | INT | Nieobecny pracownik | NOT NULL, FK → Employees |
| AbsenceTypeID | INT | Rodzaj nieobecności | NOT NULL, FK → AbsenceTypes |
| DateFrom | DATE | Pierwszy dzień nieobecności | NOT NULL |
| DateTo | DATE | Ostatni dzień nieobecności; NULL = koniec nieznany | NULL dozwolony; CHECK: NULL lub nie wcześniejsza niż DateFrom |
| Note | NVARCHAR(255) | Dodatkowa uwaga | NULL dozwolony |

Warunki wielokolumnowe: UNIQUE (EmployeeID, DateFrom); UNIQUE (EmployeeID, DateTo), czyli jeden otwarty wpis na pracownika.

### WorkCalendar

Kalendarz dni roboczych i wolnych z długością zmiany.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| WorkDate | DATE | Dzień kalendarzowy | PK, NOT NULL |
| IsWorkingDay | BIT | Czy dzień jest roboczy (1 = tak, 0 = nie) | NOT NULL, DEFAULT 1 |
| ShiftHours | DECIMAL(4,2) | Długość zmiany w godzinach | NOT NULL, DEFAULT 8; CHECK: w dzień roboczy więcej niż 0 i najwyżej 24, w dzień wolny dokładnie 0 |
| WeekNr | TINYINT | Numer tygodnia w roku | NOT NULL; CHECK: od 1 do 53 |
| Quarter | TINYINT | Numer kwartału | NOT NULL; CHECK: od 1 do 4 |
| Note | NVARCHAR(100) | Uwaga, np. nazwa święta | NULL dozwolony |

### EmployeeSchedules

Harmonogram: przydział godzin pracownika do zlecenia produkcyjnego w danym dniu.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| EmployeeScheduleID | INT | Identyfikator wpisu | PK, NOT NULL, IDENTITY(1,1) |
| EmployeeID | INT | Przydzielony pracownik | NOT NULL, FK → Employees |
| ProductionOrderID | INT | Zlecenie produkcyjne | NOT NULL, FK → ProductionOrders |
| WorkDate | DATE | Dzień pracy | NOT NULL, FK → WorkCalendar |
| Hours | DECIMAL(4,2) | Liczba godzin przydzielona do zlecenia | NOT NULL; CHECK: więcej niż 0 i najwyżej 24 |

Warunek wielokolumnowy: UNIQUE (EmployeeID, ProductionOrderID, WorkDate), czyli jeden wpis pracownika na zlecenie w danym dniu.

## Produkty, ceny i VAT

### Products

Wyroby oferowane i produkowane przez firmę.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductID | INT | Identyfikator produktu | PK, NOT NULL, IDENTITY(1,1) |
| CategoryID | INT | Kategoria produktu | NOT NULL, FK → ProductCategories (ON UPDATE CASCADE) |
| Name | NVARCHAR(100) | Nazwa produktu | NOT NULL; CHECK: niepusty tekst |
| ProductionHours | DECIMAL(6,2) | Liczba godzin pracy potrzebna do wytworzenia produktu | NOT NULL; CHECK: więcej niż 0 |

### ProductCategories

Słownik kategorii produktów.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CategoryID | INT | Identyfikator kategorii | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(50) | Nazwa kategorii | NOT NULL, UNIQUE; CHECK: niepusty tekst |

### ProductCategoryVatRates

Historia stawek VAT dla kategorii produktów.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CategoryID | INT | Kategoria, której dotyczy stawka | Część PK, NOT NULL, FK → ProductCategories |
| ValidFrom | DATETIME2 | Początek obowiązywania stawki | Część PK, NOT NULL, DEFAULT SYSDATETIME() |
| ValidTo | DATETIME2 | Koniec obowiązywania; NULL = stawka bieżąca | NULL dozwolony; CHECK: NULL lub późniejsza niż ValidFrom |
| VatRate | DECIMAL(4,2) | Stawka VAT w procentach | NOT NULL; CHECK: co najmniej 0 i mniej niż 100 |

Warunki wielokolumnowe: PK (CategoryID, ValidFrom); UNIQUE (CategoryID, ValidTo), czyli jeden otwarty wpis na kategorię.

### ProductPrices

Historia cen sprzedaży produktów.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductID | INT | Produkt, którego dotyczy cena | Część PK, NOT NULL, FK → Products (ON DELETE CASCADE, ON UPDATE CASCADE) |
| ValidFrom | DATETIME2 | Początek obowiązywania ceny | Część PK, NOT NULL, DEFAULT GETDATE() |
| ValidTo | DATETIME2 | Koniec obowiązywania; NULL = cena bieżąca | NULL dozwolony, DEFAULT NULL; CHECK: NULL lub późniejsza niż ValidFrom |
| UnitPrice | DECIMAL(10,2) | Cena jednostkowa produktu | NOT NULL; CHECK: większa od 0 |

Warunki wielokolumnowe: PK (ProductID, ValidFrom); UNIQUE (ProductID, ValidTo), czyli jeden otwarty wpis na produkt.

### ProductDetails

Skład produktu: części potrzebne do jego wytworzenia (relacja wiele do wielu między Products i Parts).

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductID | INT | Produkt | Część PK, NOT NULL, FK → Products (ON DELETE CASCADE) |
| PartID | INT | Część wchodząca w skład produktu | Część PK, NOT NULL, FK → Parts (ON DELETE CASCADE, ON UPDATE CASCADE) |
| Quantity | DECIMAL(10,3) | Ilość części na jeden produkt, w jednostce miary części | NOT NULL; CHECK: większa od 0 |

Warunki wielokolumnowe: PK (ProductID, PartID); UNIQUE (PartID, ProductID). Dana część występuje w składzie produktu tylko raz.

## Zamówienia klientów

### Orders

Nagłówki zamówień składanych przez klientów.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| OrderID | INT | Identyfikator zamówienia | PK, NOT NULL, IDENTITY(1,1) |
| CustomerID | INT | Klient składający zamówienie | NOT NULL, FK → Customers |
| EmployeeID | INT | Pracownik obsługujący zamówienie | NOT NULL, FK → Employees |
| OrderDate | DATETIME2 | Data i godzina złożenia zamówienia | NOT NULL, DEFAULT SYSDATETIME() |
| RequiredDate | DATE | Wymagany termin realizacji | NOT NULL; CHECK: nie wcześniejszy niż dzień z OrderDate |
| Discount | DECIMAL(5,2) | Rabat na zamówienie w procentach | NOT NULL, DEFAULT 0; CHECK: co najmniej 0 i mniej niż 100 |
| PaymentDate | DATETIME2 | Data i godzina płatności; NULL = brak płatności | NULL dozwolony; CHECK: nie wcześniejsza niż OrderDate (NULL spełnia warunek) |
| PaymentMethodID | INT | Metoda płatności | NULL dozwolony, FK → PaymentMethods |

### OrderDetails

Pozycje zamówień (relacja wiele do wielu między Orders i Products).

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| OrderID | INT | Zamówienie | Część PK, NOT NULL, FK → Orders |
| ProductID | INT | Zamówiony produkt | Część PK, NOT NULL, FK → Products (ON UPDATE CASCADE) |
| Quantity | INT | Zamówiona liczba sztuk | NOT NULL; CHECK: większa od 0 |

Warunek wielokolumnowy: PK (OrderID, ProductID), czyli jedna pozycja danego produktu w zamówieniu.

### OrderStatuses

Historia statusów zamówień.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| OrderID | INT | Zamówienie | Część PK, NOT NULL, FK → Orders |
| StatusID | TINYINT | Status zamówienia w danym okresie | NOT NULL, FK → OrderStatusTypes |
| ValidFrom | DATETIME2 | Moment nadania statusu | Część PK, NOT NULL |
| ValidTo | DATETIME2 | Moment zakończenia statusu; NULL = status bieżący | NULL dozwolony; CHECK: NULL lub późniejszy niż ValidFrom |

Warunki wielokolumnowe: PK (OrderID, ValidFrom); UNIQUE (OrderID, ValidTo), czyli jeden otwarty wpis na zamówienie.

### OrderStatusTypes

Słownik statusów zamówień.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| StatusID | TINYINT | Identyfikator statusu, nadawany ręcznie | PK, NOT NULL |
| Name | NVARCHAR(30) | Nazwa statusu | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| SortOrder | TINYINT | Kolejność statusu w procesie lub na liście | NOT NULL, UNIQUE; CHECK: większa od 0 |

### PaymentMethods

Słownik metod płatności.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PaymentMethodID | INT | Identyfikator metody płatności | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(50) | Nazwa metody płatności | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| IsActive | BIT | Czy metoda jest dostępna (1 = tak, 0 = nie) | NOT NULL, DEFAULT 1 |

## Części i dostawcy

### Parts

Części i materiały używane w produkcji.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PartID | INT | Identyfikator części | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(100) | Nazwa części | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| UnitID | INT | Jednostka miary części | NOT NULL, FK → PartUnits (ON DELETE CASCADE, ON UPDATE CASCADE) |
| CategoryID | INT | Kategoria części | NOT NULL, FK → PartCategories (ON DELETE CASCADE, ON UPDATE CASCADE) |

### PartCategories

Słownik kategorii części.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| CategoryID | INT | Identyfikator kategorii części | PK, NOT NULL, IDENTITY(1,1) |
| Name | NVARCHAR(100) | Nazwa kategorii | NOT NULL, UNIQUE; CHECK: niepusty tekst |

### PartUnits

Słownik jednostek miary części.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| UnitID | INT | Identyfikator jednostki | PK, NOT NULL, IDENTITY(1,1) |
| UnitName | NVARCHAR(20) | Nazwa jednostki, np. sztuka, metr | NOT NULL, UNIQUE; CHECK: niepusty tekst |

### Suppliers

Dostawcy części.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| SupplierID | INT | Identyfikator dostawcy | PK, NOT NULL, IDENTITY(1,1) |
| CompanyName | NVARCHAR(150) | Nazwa firmy dostawcy | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| NIP | CHAR(10) | Numer identyfikacji podatkowej | NOT NULL, UNIQUE; CHECK: tylko cyfry (przy typie CHAR(10) oznacza to dokładnie 10 cyfr) |
| Phone | NVARCHAR(20) | Numer telefonu | NULL dozwolony, DEFAULT NULL; CHECK: NULL lub niepusty tekst z samych cyfr |

### PartSupplies

Oferty dostawców: cena i czas oczekiwania na część w danym okresie.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PartID | INT | Oferowana część | Część PK, NOT NULL, FK → Parts (ON DELETE CASCADE, ON UPDATE CASCADE) |
| SupplierID | INT | Dostawca | Część PK, NOT NULL, FK → Suppliers (ON DELETE CASCADE, ON UPDATE CASCADE) |
| ValidFrom | DATE | Początek obowiązywania oferty | Część PK, NOT NULL, DEFAULT GETDATE() |
| ValidTo | DATETIME2 | Koniec obowiązywania; NULL = oferta bieżąca | NULL dozwolony, DEFAULT NULL; CHECK: NULL lub późniejsza niż ValidFrom |
| UnitPrice | DECIMAL(10,2) | Cena zakupu za jednostkę części | NOT NULL; CHECK: większa od 0 |
| WaitingTime | INT | Czas oczekiwania na dostawę, prawdopodobnie w dniach | NOT NULL |

Warunki wielokolumnowe: PK (PartID, SupplierID, ValidFrom); UNIQUE (PartID, SupplierID, ValidTo), czyli jeden otwarty wpis na parę część–dostawca.

### PartOrders

Zamówienia części u dostawców. Ilość jest zapisywana dopiero w PartsStockBalances.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PartOrderID | INT | Identyfikator zamówienia części | PK, NOT NULL, IDENTITY(1,1) |
| PartID | INT | Zamawiana część | NOT NULL, FK → Parts |
| SupplierID | INT | Dostawca realizujący zamówienie | NOT NULL, FK → Suppliers (ON DELETE CASCADE, ON UPDATE CASCADE) |
| OrderDate | DATE | Data złożenia zamówienia | NOT NULL, DEFAULT: bieżąca data; CHECK: nie późniejsza niż bieżąca data |

## Produkcja

### ProductionOrders

Zlecenia produkcyjne; każde dotyczy jednego produktu.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductionOrderID | INT | Identyfikator zlecenia | PK, NOT NULL, IDENTITY(1,1) |
| ProductID | INT | Wytwarzany produkt | NOT NULL, FK → Products |
| Quantity | INT | Planowana liczba sztuk | NOT NULL; CHECK: większa od 0 |
| PlannedStart | DATE | Planowany początek produkcji | NOT NULL |
| PlannedEnd | DATE | Planowany koniec produkcji | NOT NULL; CHECK: nie wcześniejszy niż PlannedStart |
| ActualStart | DATETIME2 | Faktyczny początek; NULL = nie rozpoczęto | NULL dozwolony; wymagany, gdy podano ActualEnd |
| ActualEnd | DATETIME2 | Faktyczny koniec; NULL = nie zakończono | NULL dozwolony; CHECK: NULL albo ActualStart jest podany i wcześniejszy |
| ProducedQuantity | INT | Faktycznie wyprodukowana liczba sztuk | NULL dozwolony; CHECK: NULL lub co najmniej 0 |

### ProductionAllocations

Przydział produkcji do zamówień klientów: ile sztuk ze zlecenia trafia do danego zamówienia.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductionOrderID | INT | Zlecenie produkcyjne | Część PK, NOT NULL, FK → ProductionOrders |
| OrderID | INT | Zamówienie klienta | Część PK, NOT NULL, FK → Orders |
| ProductID | INT | Przydzielany produkt | NOT NULL, FK → Products |
| AllocatedQuantity | INT | Liczba sztuk przydzielona do zamówienia | NOT NULL; CHECK: większa od 0 |

Warunek wielokolumnowy: PK (ProductionOrderID, OrderID), czyli jeden przydział zlecenia do danego zamówienia.

### ProductionOrderStatuses

Historia statusów zleceń produkcyjnych.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductionOrderID | INT | Zlecenie produkcyjne | Część PK, NOT NULL, FK → ProductionOrders |
| StatusID | TINYINT | Status zlecenia w danym okresie | NOT NULL, FK → ProductionOrderStatusTypes |
| ValidFrom | DATETIME2 | Moment nadania statusu | Część PK, NOT NULL, DEFAULT SYSDATETIME() |
| ValidTo | DATETIME2 | Moment zakończenia statusu; NULL = status bieżący | NULL dozwolony; CHECK: NULL lub późniejszy niż ValidFrom |

Warunki wielokolumnowe: PK (ProductionOrderID, ValidFrom); UNIQUE (ProductionOrderID, ValidTo), czyli jeden otwarty wpis na zlecenie.

### ProductionOrderStatusTypes

Słownik statusów zleceń produkcyjnych.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| StatusID | TINYINT | Identyfikator statusu, nadawany ręcznie | PK, NOT NULL |
| Name | NVARCHAR(30) | Nazwa statusu | NOT NULL, UNIQUE; CHECK: niepusty tekst |
| SortOrder | TINYINT | Kolejność statusu w procesie lub na liście | NOT NULL, UNIQUE; CHECK: większa od 0 |

## Stany magazynowe

### PartsStockBalances

Historia zmian stanu magazynowego części. Każda zmiana wynika z dostawy albo ze zużycia w produkcji.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| PartID | INT | Część, której dotyczy zmiana | Część PK, NOT NULL, FK → Parts |
| ChangeTimestamp | DATETIME2 | Moment zmiany stanu | Część PK, NOT NULL, DEFAULT GETDATE() |
| UnitsBalance | DECIMAL(10,3) | Wielkość zmiany: dodatnia = przyjęcie, ujemna = zużycie | NOT NULL |
| UnitsInStock | DECIMAL(10,3) | Stan magazynowy po zmianie | NOT NULL; CHECK: co najmniej 0 |
| PartOrderID | INT | Zamówienie części, z którego pochodzi dostawa | NULL dozwolony, DEFAULT NULL, FK → PartOrders (ON DELETE CASCADE, ON UPDATE CASCADE) |
| ProductionID | INT | Zlecenie produkcyjne, które zużyło część | NULL dozwolony, DEFAULT NULL, FK → ProductionOrders (ON DELETE SET NULL, ON UPDATE CASCADE) |

Warunki wielokolumnowe: PK (PartID, ChangeTimestamp); UNIQUE (PartID, ChangeTimestamp); CHECK: wypełnione jest dokładnie jedno z pól PartOrderID i ProductionID.

### ProductStockBalances

Historia zmian stanu magazynowego gotowych produktów. Każda zmiana wynika z produkcji albo z zamówienia klienta.

| Pole | Typ danych | Znaczenie | Warunki integralności |
| --- | --- | --- | --- |
| ProductID | INT | Produkt, którego dotyczy zmiana | Część PK, NOT NULL, FK → Products (ON DELETE CASCADE, ON UPDATE CASCADE) |
| ChangeTimestamp | DATETIME2 | Moment zmiany stanu | Część PK, NOT NULL, DEFAULT GETDATE() |
| UnitsBalance | DECIMAL(18,2) | Wielkość zmiany: dodatnia = przyjęcie, ujemna = wydanie | NOT NULL |
| UnitsInStock | DECIMAL(18,2) | Stan magazynowy po zmianie | NOT NULL; CHECK: co najmniej 0 |
| OrderID | INT | Zamówienie klienta, na które wydano produkt | NULL dozwolony, DEFAULT NULL, FK → Orders (ON DELETE SET NULL, ON UPDATE CASCADE) |
| ProductionID | INT | Zlecenie produkcyjne, z którego pochodzi produkt | NULL dozwolony, DEFAULT NULL, FK → ProductionOrders (ON DELETE SET NULL, ON UPDATE CASCADE) |

Warunki wielokolumnowe: PK (ProductID, ChangeTimestamp); UNIQUE (ProductID, ChangeTimestamp); CHECK: wypełnione jest dokładnie jedno z pól OrderID i ProductionID.

## Uwagi do schematu

Pięć miejsc w skrypcie warto sprawdzić przed oddaniem projektu:

1. **Stawki do 999,99.** `BaseSalary` i `Salary` mają typ DECIMAL(5,2). Wystarcza to na stawkę godzinową, ale nie na pensję miesięczną.
2. **ON DELETE SET NULL sprzeczne z CHECK.** W obu tabelach stanów magazynowych usunięcie powiązanego zlecenia lub zamówienia wyzerowałoby jedyne wypełnione źródło zmiany. CHECK na to nie pozwoli, więc usunięcie zakończy się błędem.
3. **Zbędne UNIQUE.** `UQ_PartsStockBalances` i `UQ_ProductStockBalances` powtarzają dokładnie kolumny klucza głównego.
4. **NIP firm bez kontroli cyfr.** Suppliers wymaga samych cyfr, a Companies przyjmie dowolne znaki.
5. **Niepilnowane reguły.** Schemat dopuszcza klienta będącego jednocześnie osobą i firmą (albo żadnym z nich), nakładające się okresy ValidFrom–ValidTo oraz przydział produktu innego niż w zleceniu produkcyjnym.
