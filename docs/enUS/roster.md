# Roster refresh and clearing

Scan on login builds the Officer Note fallback list after login or /reload. Turn it off to refresh manually. Rescan asks for the native roster, includes offline members and can wait up to 30 seconds. It keeps the previous successful list while waiting. Cancel stops the scan and keeps that list.

Loaded aliases can be searched by character or main. The list distinguishes personal overrides and scanned aliases. GRM lookups can resolve on demand even if a relation is absent from this list. Use /palias lookup Name to check the effective alias.

Clear all stops the scan and clears the displayed aliases. It keeps saved overrides and guild data. Removing one displayed alias hides that relation until refresh. Use Rescan to rebuild after clearing or after an Officer Note changes. The scan does not continuously poll the native roster.
