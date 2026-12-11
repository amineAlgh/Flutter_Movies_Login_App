# Flutter Movies Login App

Application développée avec Flutter et Dart dans le cadre du module de développement d'applications mobiles.

Ce projet représente la fusion de deux projets réalisés précédemment : Flutter Login App (TP1) et Flutter Movies App (TP2).

L'application permet à l'utilisateur de se connecter à travers un formulaire interactif. Après validation des informations saisies, l'utilisateur est redirigé vers une galerie de films du Studio Ghibli, dont les données sont récupérées dynamiquement depuis une API REST.

## Fonctionnalités

### Interface de connexion

- Saisie du nom d'utilisateur, de l'adresse e-mail et du mot de passe.
- Validation des champs obligatoires.
- Vérification du format de l'adresse e-mail.
- Vérification de la longueur minimale du nom et du mot de passe.
- Affichage et masquage du mot de passe.
- Redirection vers la galerie de films après validation du formulaire.

### Galerie de films

- Récupération dynamique des films depuis l'API Studio Ghibli.
- Sélection d'un film à partir d'une liste déroulante.
- Affichage du titre, de l'affiche et de la description du film sélectionné.
- Actualisation dynamique de l'interface.
- Défilement vertical du contenu.

### Menu de navigation

- Utilisation d'un menu latéral (Drawer).
- Affichage dynamique du nom et de l'adresse e-mail de l'utilisateur.
- Génération des initiales de l'utilisateur pour son avatar.
- Gestion des options Login et Logout.
- Retour à l'interface d'accueil après déconnexion.

## Technologies utilisées

- Flutter
- Dart
- Material Design
- API REST – Studio Ghibli
- Android Studio

# Aperçu de l'application :

### Interface d'accueil
<img width="483" height="885" alt="Screenshot 2026-12-11 155516" src="https://github.com/user-attachments/assets/9b300a14-6baa-4801-8ffc-ce41622faa7b" />

### Menu latéral avant connexion
<img width="491" height="877" alt="Screenshot 2026-12-11 155520" src="https://github.com/user-attachments/assets/5e6ee0dc-f149-4a8a-9cfb-a0f25309a73f" />


### Formulaire de connexion
<img width="481" height="882" alt="Screenshot 2026-12-11 155544" src="https://github.com/user-attachments/assets/555c1546-b621-46e0-aa4b-242a6d756134" />

### Redirection vers la galerie de films
<img width="486" height="891" alt="Screenshot 2026-12-11 155549" src="https://github.com/user-attachments/assets/394f022b-38b1-4664-be66-baef228b6157" />

### Menu latéral après connexion
<img width="470" height="885" alt="Screenshot 2026-12-11 155555" src="https://github.com/user-attachments/assets/f691332c-6b1b-4b7e-8306-f099a752c84c" />

### Liste déroulante des films
<img width="482" height="880" alt="Screenshot 2026-12-11 155559" src="https://github.com/user-attachments/assets/169c9eee-f60a-447f-8e66-4a167040feb2" />

### Affichage des informations du film sélectionné
<img width="477" height="873" alt="Screenshot 2026-12-11 155606" src="https://github.com/user-attachments/assets/c5441039-c2e4-4769-bc58-3eb53271bd90" />
