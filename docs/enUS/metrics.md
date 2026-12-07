# Score and spec sources

GearLens calculates GearLensScore, and InspectData stores eligible results. The displayed spec is the profile of that stored score. A valid GUID and usable metric are needed for these two fields. When GearLens is loaded, PlayerAlias checks that the score uses its current formula version.

If enabled, GLS ~5200 marks a cached score. GLS 5200 can display without the cache marker when the result is current-session data or the marker is disabled. The tilde in PlayerAlias specifically concerns cache freshness. GearLens uses its own estimate markings on its panels.

This lookup never starts an inspect or calculates score because of a chat message. To fill a missing score, enable GearLens and InspectData, inspect the reachable speaking character and allow the score to calculate. Read the next new message from that character.

A question mark can mark a partial score.
