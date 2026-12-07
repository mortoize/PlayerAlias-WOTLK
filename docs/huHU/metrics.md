# A score és a spec forrása

A GearLens számolja a GearLensScore-t, az InspectData tárolja a menthető eredményt. A kiírt spec ennek a tárolt pontnak a profilja. A két mezőhöz érvényes GUID és használható metrika kell. Ha a GearLens be van töltve, a PlayerAlias ellenőrzi a score képletverzióját.

A GLS ~5200 bekapcsolt jelölés mellett mentett score-t mutat. A GLS 5200 hullámjel nélkül jelenhet meg aktuális munkamenetben olvasott adatnál vagy kikapcsolt jelölésnél. A PlayerAlias hullámjele a cache frissességére vonatkozik. A GearLens saját felületén külön becslésjelöléseket használ.

A chatüzenet miatti lekérdezés nem indít inspectet és nem számol pontot. Hiányzó score-hoz engedélyezd a GearLenst és az InspectDatát, inspecteld az elérhető beszélő karaktert, és várd meg a számítást. Ezután a karakter következő új üzenetét nézd.

A kérdőjel részleges pontszámot jelölhet.
