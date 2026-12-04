---
layout: post
section-type: post
has-comments: true
title: "SPIPHOTO App : les albums du club dans la poche"
description: "Une application Flutter pour parcourir les albums du club photo SPIPHOTO, garder ses photos préférées et suivre l'agenda du club."
date: 2026-12-04 10:00:00 +0100
category: Projets
tags: ["flutter", "android", "firebase", "spiphoto"]
---

Le club photo [SPIPHOTO](https://www.spiphoto.fr), à Gournay-en-Bray, publie ses
albums sur son site WordPress. **SPIPHOTO App** les rend accessibles depuis un
téléphone, avec ce qu'un site web fait moins bien : feuilleter les photos du
doigt, les garder en favori ou en faire un fond d'écran.

## Ce que fait l'application

- **Un accueil en mosaïque** : l'album le plus récent en grand, puis tous les
  autres, chargés au fil du défilement.
- **Une visionneuse plein écran** : on passe d'une photo à l'autre d'un geste,
  on zoome avec deux doigts, on partage.
- **Un fond d'écran avec aperçu** : on choisit l'écran (accueil, verrouillage ou
  les deux) et on recadre la photo dans une maquette aux proportions du
  téléphone avant de la poser.
- **Mes favoris et « Le Club »** : chaque membre garde ses photos préférées, et
  l'onglet Club montre celles que les membres aiment le plus, avec ceux qui les
  ont choisies.
- **L'agenda du club** : les prochains rendez-vous, regroupés par mois, avec le
  lieu ouvert dans l'application de cartes.
- **Les galeries des adhérents** : en plus des albums du club, on peut activer
  les galeries Piwigo et Lychee de certains membres.
- **Un mode jour / nuit**, avec la même palette que le site du club.

## Sous le capot

L'application est écrite en **Flutter** (Dart). Les albums viennent de l'API
REST de WordPress, l'agenda du flux iCal public du calendrier Google du club.
La connexion passe par un compte Google **@spiphoto.fr**, via Firebase
Authentication, et les favoris sont stockés dans **Cloud Firestore**, protégés
par des règles de sécurité testées dans l'émulateur.

Le code sépare les services (accès aux données, sans interface) des écrans. Les
sources de photos (site du club, Piwigo, Lychee) partagent une même interface,
ce qui permet d'en ajouter une nouvelle sans toucher aux écrans. Des tests
automatisés couvrent notamment la lecture du calendrier et les différentes
sources, à partir de vraies réponses enregistrées.

## Où en est le projet

Les premiers essais datent de janvier 2024. Le projet a été repris en
septembre 2024, puis largement retravaillé en 2026. La **version 1.7.0** est en
test interne sur le Play Store pour les membres du club. Une publication
publique est prévue ensuite, sous un nouveau nom choisi avec les adhérents.

En attendant, l'APK Android est téléchargeable depuis les
[versions publiées sur GitHub](https://github.com/manubarnum/spiphoto_app/releases/latest).
La connexion, les favoris et l'onglet Club restent réservés aux membres.

Le code source est sur GitHub, sous licence MIT :
[manubarnum/spiphoto_app](https://github.com/manubarnum/spiphoto_app).
