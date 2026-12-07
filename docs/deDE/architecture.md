# Speicher und ElvUI-Anbindung

PlayerAlias ändert den an ElvUI Chat übergebenen Anzeigenamen. Ursprüngliches Spielerziel und GUID bleiben erhalten; Namen im Nachrichtentext werden nicht ersetzt. Es gibt weder eine zweite Ausrüstungsdatenbank noch eigene Wertungsberechnung.

Der kurzlebige Zusatzcache hält höchstens 48 Einträge für jeweils bis zu zwei Sekunden. Pro Sekunde sind maximal acht neue Datenabfragen ohne Cachetreffer erlaubt. Bei starkem Chatverkehr können Zeilen deshalb nur den Namen zeigen. InspectData- und Listenänderungen können Zusätze verwerfen. Die gelesene Notizliste ist ein separater Speicherbestand.

Andere ElvUI-Addons können ElvUI[1]:GetPlayerAlias(name, realm) verwenden oder mit RegisterPlayerAliasCallback einen Callback anmelden. Abmelden erfolgt mit UnregisterPlayerAliasCallback und derselben Funktionsreferenz. Registrieren ruft den Callback nicht sofort auf. Gemeinsame Tabellen sind nur zu lesen; Wertungszusätze gehören nicht zur Alias-API.
