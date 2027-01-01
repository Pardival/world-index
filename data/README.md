# Données de la V1

Données récupérées le 1er janvier 2027. Encodage UTF-8, séparateur `,`, point décimal.

| Fichier | Contenu | Lignes |
|---|---|---|
| `countries.csv` | Identité des pays | 197 |
| `indicators.csv` | Définition des métriques (topique, unité, source) | 14 |
| `indicator_values.csv` | Valeurs par pays, métrique et année, depuis 2000 | 68 676 |
| `latest_values_preview.csv` | Aperçu à lire : un pays par ligne, dernière valeur de chaque indicateur. Ne pas importer | 197 |
| `leaders.csv` | Chefs d'État et de gouvernement, avec leur titre et leur parti | 389 |
| `country_histories.csv` | Résumé historique en anglais | 197 |
| `countries.geojson` | Contours des pays pour la carte et le globe | 242 formes |

Le code ISO à 3 lettres relie les fichiers : `iso3` dans `countries.csv` et le GeoJSON, `country_iso3` dans les autres fichiers CSV.

`indicator_code` relie `indicator_values.csv` à `indicators.csv`. La colonne `source_code` garde le code d'origine de la Banque mondiale.

Le contenu est en anglais, langue de la V1. `name_fr` est conservé dans `countries.csv`.

## Périmètre

193 membres de l'ONU, plus le Vatican, la Palestine, le Kosovo et Taïwan (`un_member = false`).

## Particularités

- Une valeur absente n'a pas de ligne. Elle ne vaut pas 0.
- La dernière année disponible varie selon la métrique (2024 ou 2025) et selon le pays.
- Taïwan et le Vatican n'ont aucune valeur : la Banque mondiale ne les publie pas.
- Dans `countries.csv`, `capital`, `currencies`, `languages` et `borders` peuvent contenir plusieurs valeurs séparées par `;`.
- Le Kosovo n'a pas de code ISO officiel. `XKX` est utilisé partout.
- Dans le GeoJSON, 45 territoires hors périmètre (Groenland, Porto Rico, etc.) ont `iso3 = null`.

### Dirigeants

- `role` vaut `head_of_state` (président, monarque) ou `head_of_government` (Premier ministre, ou président selon le pays).
- Un pays peut avoir plusieurs chefs d'État : Andorre, Bosnie-Herzégovine, Saint-Marin.
- `title` donne le titre affichable : President, King, Prime Minister, Emir, Grand Duke, etc.
- En Suisse, le Conseil fédéral exerce les deux rôles collectivement.
- Corrigés à la main, car Wikidata était périmé ou faux : Arabie saoudite, Bénin, Chypre (titre), Ghana, Malawi, Myanmar, Ouzbékistan, Samoa, Zambie.
- `party` est vide si Wikidata n'en donne pas. Plusieurs partis sont séparés par `;`, et un ancien parti peut s'y trouver.
- `start_date` est vide pour certains dirigeants. Une date au 1er janvier peut signifier que seule l'année est connue.
- Wikidata est modifiable par tous et peut être en retard. À vérifier : Samoa et Saint-Marin (mandats de 6 mois).
- Chef d'État absent : Bangladesh, Guinée-Bissau.
- Chef de gouvernement absent : Botswana, Pérou, Saint-Marin, Syrie, Tchad, Venezuela, Zambie.

### Résumés historiques

- Introduction de l'article Wikipédia « History of… », coupée à 1 200 caractères maximum en fin de phrase.
- Aucun n'est vide. Sept pays ont moins de 250 caractères : Burkina Faso, Cap-Vert, Congo, Guinée équatoriale, Macédoine du Nord, Mozambique, Sénégal.

## Sources et licences

| Source | Utilisée pour | Licence |
|---|---|---|
| [World Bank, World Development Indicators](https://datacatalog.worldbank.org/search/dataset/0037712) | Métriques et valeurs | CC BY 4.0 |
| [mledoze/countries](https://github.com/mledoze/countries) | Identité des pays | ODbL 1.0 |
| [Natural Earth](https://www.naturalearthdata.com/), échelle 1:50m | Contours | Domaine public |
| [Wikidata](https://www.wikidata.org) | Dirigeants et partis | CC0 |
| [Wikipédia en anglais](https://en.wikipedia.org) | Résumés historiques | CC BY-SA 4.0 |

La Banque mondiale, mledoze/countries et Wikipédia doivent être citées sur le site. Pour Wikipédia, afficher le lien `source_url` et la licence sous chaque résumé, et signaler que le texte est abrégé.
