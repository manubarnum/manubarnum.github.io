---
layout: post
section-type: post
has-comments: true
title: "Planche Contact : présenter ses adhérents et ses partenaires"
description: "Une extension WordPress pour gérer les membres, bienfaiteurs et partenaires d'une association, et les afficher en grille, en pellicule ou en diaporama."
date: 2026-12-04 12:00:00 +0100
category: Projets
tags: ["wordpress", "php", "associations"]
---

Une association a souvent besoin de montrer qui la fait vivre : ses adhérents,
ses bienfaiteurs, ses partenaires. Sur beaucoup de sites, ces listes sont tapées
à la main dans une page, et vite périmées. **Planche Contact** est une extension
WordPress qui en fait une vraie liste, gérée depuis l'administration.

Le nom est un clin d'œil à la photo : une *planche contact*, c'est la feuille où l'on
tirait tous les négatifs d'une pellicule côte à côte.

## Gérer ses membres

L'extension ajoute un menu « Planche Contact » à l'administration. Pour chaque
membre, on renseigne :

- son nom et l'adresse de son site ;
- son logo et une photo ;
- son ordre d'affichage ;
- s'il est visible ou masqué.

Les membres sont classés par catégories. « Adhérent », « Bienfaiteur » et
« Partenaire » sont créées d'office, et on peut en ajouter d'autres.

## Trois façons de les afficher

Un seul shortcode, `[planche_contact]`, avec trois modes d'affichage :

- **Grille** : une grille de logos, dont on règle la taille, l'espacement et
  l'alignement.
- **Pellicule** : une bande de film qui défile, avec les photos des membres.
  Elle s'arrête au survol et se fait glisser du doigt sur téléphone. Elle est
  faite **en CSS seul**, sans JavaScript.
- **Diaporama** : un membre à la fois, en fondu, pensé pour une colonne ou une
  barre latérale.

Par exemple, `[planche_contact categorie="partenaire"]` affiche les logos des
partenaires, et `[planche_contact categorie="adherent" affichage="pellicule"]`
fait défiler les adhérents.

## Des choix assumés

- **Pas de page individuelle par membre, pas de suivi des visiteurs.** Les liens
  s'ouvrent simplement dans un nouvel onglet.
- **Des photos automatiques, en option** : l'extension peut aller chercher une
  photo sur le site de chaque membre, pour les catégories choisies. C'est
  désactivé par défaut, et les partenaires gardent toujours leur logo.
- **Traduite** : l'interface est en anglais, avec la traduction française
  incluse.

L'extension est utilisée sur [spiphoto.fr](https://www.spiphoto.fr), dans
l'en-tête (la pellicule des adhérents) et le pied de page (les partenaires).
Elle est en **version 0.3.3**, sous licence GPL, et pourrait servir à n'importe
quelle association :
[manubarnum/planche-contact](https://github.com/manubarnum/planche-contact).

*Mis à jour le 8 décembre 2026 : version 0.3.3, qui corrige deux défauts
d'affichage (dans le diaporama et dans les écrans d'administration des membres).*
