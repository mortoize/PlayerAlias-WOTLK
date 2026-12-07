# Memória és ElvUI-illesztés

A PlayerAlias az ElvUI Chatnek átadott megjelenítési nevet módosítja, az eredeti játékoscélpontot és GUID-ot megőrzi. Az üzenet szövegében nem cserél neveket. Nem tart második gearadatbázist, és nem számol pontszámot.

A rövid ideig élő utótag-cache legfeljebb 48 bejegyzést tart, egyenként legfeljebb két másodpercig. Másodpercenként legfeljebb nyolc cache nélküli lekérdezés fut. Forgalmas chatben ezért egyes sorok csak a nevet mutatják. Releváns InspectData-frissítés és rosterváltozás érvénytelenítheti az utótagot. Az Officer Note aliaslistája ettől külön, memóriában épül fel.

Más ElvUI-addon az ElvUI[1]:GetPlayerAlias(name, realm) hívással kérheti le a feloldott nevet, a RegisterPlayerAliasCallback hívással pedig értesítést kérhet. Ezek a felületek az aliast adják, a chat utótagmezői külön megjelenítési funkciót alkotnak. Az illesztési részletek az addon README fájljában vannak.
