 
# VotingSystem

Ky projekt është një aplikacion në C# dhe PostgreSQL që simulon një
sistem zgjedhor. Aplikacioni mundëson menaxhimin e votuesve, kandidatëve,
partive politike dhe procesin e votimit.

## Teknologjitë
- C# (.NET)
- PostgreSQL
- Npgsql
- Visual Studio
- pgAdmin

## Arkitektura
Projekti është i ndarë në:
- UI – menu dhe ndërfaqe për përdoruesin
- Services – logjika e aplikacionit
- Repositories – CRUD operacionet dhe databaza
- Models – klasat e entiteteve

## Funksionalitetet
- Menaxhimi i votuesve
- Menaxhimi i kandidatëve
- Regjistrimi i votave
- Parandalimi i votimit të dyfishtë
- Shfaqja e rezultateve
- Eksportimi i votave në CSV

## Databaza
Databaza është e normalizuar dhe përmban tabela të lidhura
me foreign keys dhe indekse për performancë.

## Ekzekutimi
1. Krijo databazën në PostgreSQL
2. Ekzekuto skriptet SQL
3. Përditëso connection string
4. Run aplikacionin në Visual Studio

## Autori
Leutrim Hajra
