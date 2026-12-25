# Applis d'atelier

Les applis de l'atelier, chacune dans un seul fichier HTML qui s'ouvre dans Edge ou Chrome.

| Appli | Fichier | Version |
|---|---|---|
| <img src="icones/fiche-debit.png" width="24">**Fiche de débit** : lit un STEP SolidWorks et sort la fiche de débit (Excel, PDF) | `fiche-debit/Fiche de debit.html` | D2 |
| <img src="icones/commandes-matiere.png" width="24">**Commandes matière** : transforme l'Excel de la fiche de débit en commandes fournisseurs | `commandes/Commandes matiere.html` | A |
| <img src="icones/heures-fabrication.png" width="24">**Heures de fabrication** : heures prévues et réelles, pointage, chrono, export Excel | `heures/Appli heures.html` (en ligne : `heures/`) | C |

## En ligne

https://axelpoipy-source.github.io/applis-atelier/ : chaque appli a un bouton **Installer sur le bureau** ; sur le bureau, le même bouton devient **Mettre à jour**.

## Mettre à jour (le plus simple)

Double-clic sur **Mettre a jour les applis** sur le bureau : il télécharge la dernière version des trois applis dans le dossier *Applis atelier*, sans rien demander. Le bouton **⬇ Mettre à jour** dans chaque appli dit seulement s'il y a une nouvelle version.

## Première installation (Windows)

1. Sur cette page, bouton vert **Code** puis **Download ZIP**.
2. Ouvrir le ZIP téléchargé, puis **Extraire tout**.
3. Double-cliquer sur **Installer ou mettre a jour.bat**.

Les applis sont copiées dans le dossier **Applis atelier** du bureau, et trois raccourcis avec icône
apparaissent sur le bureau. Refaire les mêmes étapes à chaque nouvelle version : les données saisies
(fournisseurs, historique des commandes) restent dans le navigateur et ne sont pas effacées.

## Remarques

- La fiche de débit a besoin d'internet (elle charge le lecteur STEP depuis un CDN).
- Commandes matière marche hors ligne.
