# Flutter Movies Login App

Cette application Flutter réunit deux TP de développement mobile. Le premier fournit l’accueil, le menu latéral et le formulaire de connexion. Le second permet de parcourir les films du Studio Ghibli.

## Utilisation

1. Depuis l’accueil, ouvrir le menu en haut à gauche et choisir **Login**.
2. Saisir un nom de deux caractères minimum, une adresse e-mail valide et un mot de passe d’au moins six caractères. Le bouton en forme d’œil permet de vérifier la saisie du mot de passe.
3. Appuyer sur **Se connecter**. La page **Movies App** charge le catalogue depuis l’API Studio Ghibli.
4. Choisir un titre dans la liste déroulante pour afficher son affiche et sa description.
5. Ouvrir le menu pour retrouver le nom, l’adresse e-mail et les initiales de l’utilisateur. **Logout** ferme la session et ramène à l’accueil.

La connexion est un exercice de validation locale. Les informations saisies restent en mémoire pendant la session. Une connexion Internet est nécessaire pour charger les films et leurs affiches.

## Lancement sur Android

Ouvrir le dossier contenant `pubspec.yaml` dans Android Studio, démarrer un émulateur Android, puis exécuter ces commandes à la racine du projet.

```sh
flutter pub get
flutter run
```

## Sources

Le code Dart se trouve dans `lib/`. Le modèle `User` conserve les informations de session. Les écrans `HomePage`, `LoginPage` et `MoviesPage` gèrent le parcours de navigation. Le widget `MovieCard` affiche le film sélectionné.

Catalogue utilisé : [API Studio Ghibli](https://ghibliapi.vercel.app/films).
