# Memory and ElvUI integration

PlayerAlias changes the display name passed to ElvUI Chat while preserving the original player target and GUID. It does not replace names in message text. The addon does not store a second gear database or compute scores.

The short-lived suffix cache holds at most 48 entries for up to two seconds each. At most eight cache-miss lookups run per second. A busy chat can therefore show just the name on some lines. Relevant InspectData updates and roster changes can invalidate cached suffixes. The Officer Note alias list is separate and is built in memory.

Other ElvUI addons can use ElvUI[1]:GetPlayerAlias(name, realm) for the resolved name, or register a callback with RegisterPlayerAliasCallback. These APIs provide the alias, while the chat suffix fields are a separate display feature. The addon README lists the integration details.
