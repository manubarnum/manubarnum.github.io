---
layout: post
section-type: post
has-comments: true
title: "SPIPHOTO FSE : un thème WordPress pensé pour la photo"
description: "Le thème Full Site Editing du site du club photo SPIPHOTO : mode sombre, mise en page magazine, et des performances soignées."
date: 2026-12-04 11:00:00 +0100
category: Projets
tags: ["wordpress", "php", "css", "spiphoto"]
---

Un site de club photo a une exigence simple : **mettre les photos en valeur**.
C'est le rôle de **SPIPHOTO FSE**, le thème WordPress du site
[spiphoto.fr](https://www.spiphoto.fr).

## Un thème « Full Site Editing »

Le thème suit l'approche moderne de WordPress, le *Full Site Editing* : en-tête,
pied de page et modèles de pages sont faits de blocs, modifiables dans l'éditeur
de site, sans toucher au code. Les couleurs, les polices et les espacements sont
définis dans un seul fichier, `theme.json`.

## Ce qui le caractérise

- **Le mode sombre par défaut**, qui met les photos en valeur. Un bouton Jour / Nuit permet de basculer, et le choix est mémorisé.
- **Une palette olive et mauve prune**, avec trois polices : Playfair Display
  pour les titres, Source Serif 4 pour le texte, DM Sans pour l'interface.
- **Une mise en page magazine** : sur l'accueil, le dernier article occupe toute
  la largeur, puis les suivants s'affichent en grille de cartes.
- **Des articles en deux colonnes** : le texte d'un côté, la galerie de l'autre,
  qui défilent ensemble.
- **Un menu propre aux membres**, affiché quand ils sont connectés.
- **Des animations discrètes**, désactivées pour qui a demandé à limiter les
  animations dans son système.

## Le soin invisible

Une bonne partie du travail ne se voit pas :

- les polices sont **hébergées sur le site**, sans appel à Google Fonts, ce qui
  est plus rapide et plus respectueux du RGPD ;
- le JavaScript est léger, sans bibliothèque externe ;
- la première photo de la page se charge en priorité, pour un affichage rapide.

## Un projet vivant

Son historique (plus de cent modifications depuis mars 2026) est tenu à jour dans
le README : chaque version y explique ce qui a changé et pourquoi. L'affichage des
adhérents et des partenaires est confié à une extension dédiée,
[Planche Contact]({% post_url 2026-12-04-planche-contact %}).

Depuis la version 1.6, le thème n'est plus réservé au club : il peut servir à
n'importe quel site WordPress. C'est l'objet d'un
[article à part]({% post_url 2026-12-08-spiphoto-fse-theme-pour-tous %}).

Le code est sur GitHub :
[manubarnum/spiphoto_web](https://github.com/manubarnum/spiphoto_web).

*Mis à jour le 8 décembre 2026 : depuis la version 1.8.0, les en-têtes de sécurité
HTTP et les données structurées ne font plus partie du thème. Les règles de
WordPress les réservent aux extensions, et ce sont désormais des extensions qui
s'en chargent sur spiphoto.fr.*
