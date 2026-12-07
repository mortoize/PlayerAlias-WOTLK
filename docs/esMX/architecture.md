# Memoria e integración con ElvUI

PlayerAlias cambia el nombre mostrado enviado a ElvUI Chat y conserva el destino original y el GUID. No reemplaza nombres dentro del texto del mensaje, no guarda otra base de equipo y no calcula puntuaciones.

La caché de sufijos contiene como máximo 48 entradas durante dos segundos cada una. Se permiten hasta ocho consultas sin coincidencia en caché por segundo. En un chat muy activo algunas líneas pueden mostrar solo el nombre. Los cambios de InspectData y de la lista pueden invalidar los sufijos. La lista de notas es independiente.

Otros addons pueden usar ElvUI[1]:GetPlayerAlias(name, realm) o RegisterPlayerAliasCallback. UnregisterPlayerAliasCallback elimina el callback usando la misma referencia de función. Registrarlo no lo ejecuta de inmediato. Las tablas compartidas son solo de lectura; los sufijos de puntuación son una función aparte de la API de alias.
