---
layout: post
section-type: post
has-comments: true
title: "SPIPHOTO FSE devient un thème pour tous"
description: "Le thème WordPress du club photo SPIPHOTO est désormais générique, traduisible et conforme aux règles des thèmes WordPress : il peut servir à n'importe quel site."
date: 2026-12-08 10:00:00 +0100
category: Projets
tags: ["wordpress", "php", "open-source", "spiphoto"]
---

J'ai présenté [SPIPHOTO FSE]({% post_url 2026-12-04-theme-wordpress-spiphoto-fse %}),
le thème WordPress du club photo [SPIPHOTO](https://www.spiphoto.fr), il y a
quelques jours. Depuis, il a changé de nature : conçu pour un seul site, il peut
maintenant servir à **n'importe quel site WordPress**, celui d'un autre club,
d'une association ou d'un photographe.

Pour en arriver là, il fallait sortir du thème tout ce qui appartenait au club.

## Ce qui est propre à chaque site se règle dans l'administration

Les textes du club étaient écrits dans le thème lui-même. Ils sont remplacés par
des réglages, dans **Réglages → Général**, section « Thème SPIPHOTO FSE » :

- la présentation affichée dans le pied de page ;
- l'année de création, pour le copyright (« © Nom du site 2004–2026 ») ;
- la mention de licence des photographies ;
- les idées de recherche proposées sous le champ de recherche.

Un réglage laissé vide n'affiche rien, ou une valeur par défaut : les idées de
recherche deviennent alors les étiquettes les plus utilisées du site.

Les menus sont créés à l'activation avec un contenu neutre (l'accueil, les pages,
les catégories principales), à modifier ensuite dans l'éditeur. Un menu existant
n'est jamais touché.

Pour spiphoto.fr, rien n'a changé à l'écran : les textes du club sont fournis par
une extension propre au site, grâce aux filtres que le thème met à
disposition des développeurs.

## Un thème traduit

Depuis la version 1.7, tous les textes du thème sont écrits en anglais et la
traduction française est livrée avec lui. Un site en français l'affiche en
français, un site dans une autre langue en anglais. Une traduction dans une
nouvelle langue se fait à partir du catalogue fourni, sans toucher au code.

## Conforme aux règles des thèmes WordPress

La version 1.8 applique les règles de WordPress pour les thèmes, vérifiées avec
l'outil Theme Check. Un thème doit s'occuper de l'apparence ; le reste revient aux
extensions. J'ai donc retiré du thème :

- ses blocs maison, remplacés par des groupes ordinaires, avec le même affichage ;
- les en-têtes de sécurité HTTP et les données structurées des articles, que des
  extensions prennent en charge sur spiphoto.fr ;
- quelques réglages techniques de WordPress, comme la suppression des émojis.

Le thème a aussi reçu un fichier de présentation au format attendu par
wordpress.org, et des étiquettes corrigées.

## Prêt à être partagé

- **Une capture d'écran neutre** : un club photo fictif, illustré de photos du
  domaine public. Plus aucune photo ni aucun nom d'adhérent de SPIPHOTO.
- **Des licences claires** : le code est sous licence GPL v2 ou ultérieure, les
  trois polices sous licence SIL Open Font.
- **Une extension facultative** : [Planche Contact]({% post_url 2026-12-04-planche-contact %})
  affiche les sites des adhérents dans l'en-tête et les logos des partenaires dans
  le pied de page. Sans elle, ces deux emplacements disparaissent simplement.
  Sur téléphone, les partenaires défilent désormais en diaporama.

Il faut WordPress 6.5 au minimum et PHP 8.1. Le thème, sa documentation (en
français) et son journal des modifications sont sur GitHub :
[manubarnum/spiphoto_web](https://github.com/manubarnum/spiphoto_web).
