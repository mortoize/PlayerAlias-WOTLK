# Alias source order

Your saved manual override comes first. With GRM resolution enabled, a known GRM relationship comes next. This can be a synchronized link available to your character. If GRM knows the name should remain independent, PlayerAlias respects that decision instead of restoring an Officer Note alias.

When GRM has no answer, a readable Officer Note provides the fallback. The parser matches whole names against the guild roster, including offline members. For example, Main: Mortoize N:590 can resolve to Mortoize if that name exists in the roster. N:590 B:610 alone identifies no main.

A chain such as AltA -> AltB -> Main can resolve to Main. Two conflicting roster names or a cycle leave the original name. Lookups are realm-aware, so a same-named character on another realm cannot inherit the local alias.
