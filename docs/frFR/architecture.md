# Mémoire et intégration ElvUI

PlayerAlias change le nom d’affichage transmis au chat ElvUI tout en conservant la cible du joueur et son GUID. Il ne remplace pas les noms dans le texte des messages, ne crée pas une seconde base d’équipement et ne calcule aucun score.

Le cache des suffixes conserve au maximum 48 entrées pendant deux secondes chacune. Huit consultations non présentes en cache sont autorisées par seconde. Un chat chargé peut donc n’afficher que le nom sur certaines lignes. Les changements InspectData ou de liste peuvent invalider les suffixes. La liste issue des notes est distincte.

Les autres addons ElvUI peuvent utiliser ElvUI[1]:GetPlayerAlias(name, realm) et RegisterPlayerAliasCallback. UnregisterPlayerAliasCallback retire le rappel avec la même référence de fonction. L’enregistrement ne l’appelle pas immédiatement. Les tables partagées sont à lire uniquement ; les suffixes de score sont indépendants de cette API.
