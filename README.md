# Bedrijfsportaal – iPhone testversie

Dit pakket bevat een mobiele webapp voor bouw- en interieurbouwbedrijven.

## Inhoud
- `index.html` – de webapp (klanten, projecten, dagrapporten, foto's, materiaal, gereedschap en planning).
- `manifest.webmanifest` – instellingen om de webapp aan het beginscherm toe te voegen.
- `sw.js` – basis offline caching van de app-shell.
- `schema.sql` – databaseschets voor een latere gedeelde backend.

## Publiceren met GitHub Pages
1. Maak op GitHub een **nieuwe, openbare repository** met de naam `bedrijfsportaal`.
2. Kies **Add file → Upload files**.
3. Upload de bestanden uit deze map rechtstreeks naar de hoofdmap van de repository: `index.html`, `manifest.webmanifest`, `sw.js` en `schema.sql`.
4. Kies **Commit changes**.
5. Open in de repository **Settings → Pages**.
6. Kies bij **Build and deployment**: `Deploy from a branch`.
7. Kies branch `main` en map `/ (root)`, en sla op.
8. Wacht tot GitHub de website-URL toont. Die heeft normaal de vorm `https://JOUWGEBRUIKERSNAAM.github.io/bedrijfsportaal/`.
9. Open die URL in Safari op de iPhone. Tik op **Deel** → **Zet op beginscherm** → **Voeg toe**.

## Belangrijk: dit is nog een demonstratieversie
- Klant- en projectgegevens worden alleen lokaal in de browser van dat ene apparaat opgeslagen.
- De demoaccounts en wachtwoorden zijn openbaar zichtbaar in de broncode en zijn niet beveiligd.
- Er is nog geen centrale database, echte gebruikersauthenticatie of synchronisatie tussen werknemers.
- De offline functie bewaart alleen de app-shell; lokale registraties worden niet naar andere apparaten gesynchroniseerd.
- Gebruik deze versie daarom uitsluitend om de schermen en bediening te testen. Voer nog geen echte klantgegevens in.

## Nodig voor de echte bedrijfsapp
Er moet nog een beveiligde backend worden ingericht (bijvoorbeeld Supabase/PostgreSQL), met echte accounts, meerdere beheerders, werknemersrechten, server-side toegangscontrole, synchronisatie en een offline wachtrij. Daarvoor moet de eigenaar zelf een backendproject aanmaken en de projectgegevens veilig beschikbaar stellen; zet nooit geheime sleutels in een openbare GitHub-repository.
