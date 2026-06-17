Magazine Infos — Gestion des Rédacteurs

Application mobile Flutter permettant la gestion complète des rédacteurs d'un magazine numérique, avec stockage en temps réel via Firebase Firestore. L'application suit l'architecture MVC (Model-View-Controller).

Table des matières

1. [Présentation du projet]
2. [Architecture MVC]
3. [Structure des fichiers]
4. [Fonctionnalités détaillées](
5. [Classes et fichiers]
6. [Opérations CRUD]
7. [Lancer le projet]

1. Présentation du projet

Nom du projet : activite_firebase  
Plateforme : Android  
Technologies : Flutter · Dart · Firebase Firestore  
Architecture : MVC (Model-View-Controller)

L'application permet à un utilisateur de :

- Consulter la page d'accueil du Magazine Infos
- Ajouter un nouveau rédacteur (nom + spécialité)
- Consulter la liste de tous les rédacteurs en temps réel
- Modifier les informations d'un rédacteur existant
- Supprimer un rédacteur avec confirmation

Toutes les données sont stockées dans **Firebase Firestore** et synchronisées en temps réel sans rechargement manuel.

2. Architecture MVC

L'application est organisée selon le patron de conception **MVC**, qui sépare clairement les responsabilités en trois couches :

```
┌─────────────────────────────────────────────────────┐
│                      VIEW                           │
│  Pages Flutter · Widgets réutilisables              │
│  → Affiche les données, capte les actions           │
│  → Ne touche JAMAIS Firestore directement           │
└──────────────────────┬──────────────────────────────┘
                       │ appelle
┌──────────────────────▼──────────────────────────────┐
│                   CONTROLLER                        │
│  RedacteurController                                │
│  → Centralise toute la logique métier               │
│  → Seul point de contact avec Firestore             │
└──────────────────────┬──────────────────────────────┘
                       │ lit / écrit
┌──────────────────────▼──────────────────────────────┐
│                     MODEL                           │
│  Redacteur                                          │
│  → Représente les données d'un rédacteur            │
│  → Convertit les documents Firestore en objets Dart │
└─────────────────────────────────────────────────────┘
```

| Couche | Classe | Responsabilité |
|---|---|---|
| Model | `Redacteur` | Données métier, conversion Firestore ↔ Dart |
| Controller | `RedacteurController` | CRUD Firestore, stream temps réel |
| View | Pages + Widgets | Interface utilisateur, navigation |

Règle fondamentale : les vues ne manipulent jamais `FirebaseFirestore` directement. Elles appellent uniquement les méthodes du contrôleur.

 3. Structure des fichiers

```
lib/
├── main.dart                        # Point d'entrée, initialisation Firebase
├── models/
│   └── redacteur.dart               # Classe Redacteur (Model)
├── controllers/
│   └── redacteur_controller.dart    # Classe RedacteurController (Controller)
├── views/
│   ├── page_accueil.dart            # Page d'accueil + Drawer
│   ├── ajout_redacteur_page.dart    # Formulaire d'ajout
│   ├── redacteur_info_page.dart     # Liste des rédacteurs (temps réel)
│   ├── modifier_redacteur_page.dart # Formulaire de modification
│   └── supprimer_redacteur_page.dart# Page de confirmation de suppression
└── widgets/
    ├── section_titre.dart           # Titre et sous-titre du magazine
    ├── section_texte.dart           # Description textuelle du magazine
    ├── section_icone.dart           # Icônes Tel, Mail, Partage
    └── section_service.dart         # Grille d'images des rubriques

android/
├── app/
│   ├── build.gradle.kts             # Config Gradle du module app + Firebase
│   └── google-services.json         # Fichier de config Firebase (à télécharger)
└── build.gradle.kts                 # Config Gradle racine + plugin Google Services
```


4. Fonctionnalités détaillées

Page d'accueil

La page d'accueil est le point d'entrée de l'application. Elle affiche :

- Une **AppBar** rose avec le titre "Magazine Infos" et une icône de recherche
- Une **image de couverture** en haut de page
- Le **titre et la description** du magazine (`SectionTitre`)
- Un **texte descriptif** sur le magazine (`SectionTexte`)
- Des **icônes cliquables** pour Tel, Mail et Partage (`SectionIcone`)
- Une **grille d'images** représentant les rubriques du magazine (`SectionService`)
- Un **menu Drawer** accessible via l'icône ☰

Le contrôleur `RedacteurController` est instancié ici et **injecté** dans toutes les pages destination via leurs constructeurs.

---

### Menu Drawer

Le Drawer est le panneau de navigation latéral qui s'ouvre depuis l'icône ☰. Il contient deux entrées :

- **Ajouter un Rédacteur** → navigue vers `AjoutRedacteurPage`
- **Informations des Rédacteurs** → navigue vers `RedacteurInfoPage`

Le contrôleur est passé à chaque page au moment de la navigation, assurant que toutes les pages partagent la même instance.

---

### Ajouter un rédacteur

Accessible depuis le Drawer. Cette page contient un formulaire avec :

- Un champ **Nom** avec validation (champ obligatoire)
- Un champ **Spécialité** avec validation (champ obligatoire)
- Un bouton **Ajouter le rédacteur**

Comportement lors de la soumission :

- Le formulaire est validé via `GlobalKey<FormState>`
- Les valeurs sont nettoyées avec `.trim()` pour supprimer les espaces
- La méthode `controller.ajouterRedacteur()` est appelée
- Un `AlertDialog` de succès s'affiche, puis retour à la page précédente
- En cas d'erreur Firestore, un `SnackBar` rouge s'affiche

Les `TextEditingController` sont libérés dans `dispose()` pour éviter les fuites mémoire.

---

### Liste des rédacteurs (temps réel)

Accessible depuis le Drawer. Cette page affiche tous les rédacteurs stockés dans Firestore grâce à un `StreamBuilder` :

- **Chargement** : un `CircularProgressIndicator` s'affiche pendant la connexion
- **Collection vide** : un message "Aucun rédacteur trouvé" s'affiche
- **Erreur** : le message d'erreur Firestore s'affiche en rouge
- **Données disponibles** : une `ListView` de `Card` s'affiche, chaque carte montrant le nom et la spécialité

Chaque carte contient deux icônes :
- ✏️ **Modifier** → navigue vers `ModifierRedacteurPage` avec l'objet rédacteur
- 🗑️ **Supprimer** → navigue vers `SupprimerRedacteurPage` avec l'objet rédacteur

La liste se met à jour **automatiquement** dès qu'un ajout, une modification ou une suppression est effectuée dans Firestore, sans aucune action de l'utilisateur.

---

### Modifier un rédacteur

Accessible depuis la liste via l'icône ✏️. Cette page reçoit l'objet `Redacteur` existant en paramètre.

Comportement :

- Dans `initState()`, les champs sont **préremplis** avec les données actuelles du rédacteur
- L'utilisateur modifie les valeurs souhaitées
- Le bouton **Enregistrer les modifications** déclenche la validation
- La méthode `controller.modifierRedacteur(id, nom, specialite)` est appelée
- Un `AlertDialog` confirme la modification, puis retour à la liste

---

### Supprimer un rédacteur

Accessible depuis la liste via l'icône 🗑️. Cette page affiche une confirmation avant toute suppression.

Elle affiche :
- Une icône d'avertissement orange
- Le nom et la spécialité du rédacteur concerné
- Un bouton rouge **Supprimer le rédacteur**
- Un bouton **Annuler** pour revenir sans rien faire

Si l'utilisateur confirme :
- La méthode `controller.supprimerRedacteur(id)` est appelée
- Un `AlertDialog` confirme la suppression réussie
- Retour automatique à la liste


5. Classes et fichiers

`Redacteur` — Model

Représente les données d'un rédacteur. Ne contient aucun widget ni logique d'interface.

```dart
class Redacteur {
  final String id;          // identifiant Firestore (généré automatiquement)
  final String nom;         // nom du rédacteur
  final String specialite;  // domaine de spécialité
}
```

**Méthodes importantes :**

`factory Redacteur.fromFirestore(DocumentSnapshot doc)` — constructeur factory qui crée un objet `Redacteur` depuis un document Firestore. Utilise `doc.id` pour l'identifiant et `doc.data()` pour les champs.

`Map<String, dynamic> toMap()` — convertit l'objet en Map pour l'envoi vers Firestore lors d'un ajout ou d'une mise à jour.

`RedacteurController` — Controller

Centralise tous les accès à Firestore. Les vues n'appellent que ses méthodes.

**Attributs :**
- `_firestore` : instance privée de `FirebaseFirestore`

**Méthodes :**

| Méthode | Type | Description |
|---|---|---|
| `redacteursStream` | `Stream<QuerySnapshot>` | Flux temps réel sur la collection |
| `ajouterRedacteur(nom, specialite)` | `Future<void>` | Crée un nouveau document |
| `modifierRedacteur(id, nom, specialite)` | `Future<void>` | Met à jour un document existant |
| `supprimerRedacteur(id)` | `Future<void>` | Supprime un document par son id |

 `main.dart`

Point d'entrée de l'application. Initialise Firebase avant le démarrage de l'interface :

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // obligatoire avant tout appel async
  await Firebase.initializeApp();            // connexion aux services Firebase
  runApp(const MonApplication());
}
```

`WidgetsFlutterBinding.ensureInitialized()` est nécessaire pour permettre les opérations asynchrones avant `runApp()`.

Widgets réutilisables

| Widget | Contenu |
|---|---|
| `SectionTitre` | Titre du magazine en gras + sous-titre en italique |
| `SectionTexte` | Paragraphe descriptif justifié |
| `SectionIcone` | Trois `CircleAvatar` cliquables : Tel, Mail, Partage |
| `SectionService` | `GridView` 2×2 avec images réseau + overlay dégradé + titre |

6. Opérations CRUD

| Opération | Méthode controller | Page | Firestore |
|---|---|---|---|
| **Create** | `ajouterRedacteur()` | `AjoutRedacteurPage` | `collection.add({})` |
| **Read** | `redacteursStream` | `RedacteurInfoPage` | `collection.snapshots()` |
| **Update** | `modifierRedacteur()` | `ModifierRedacteurPage` | `doc(id).update({})` |
| **Delete** | `supprimerRedacteur()` | `SupprimerRedacteurPage` | `doc(id).delete()` |

7. Lancer le projet

```bash
# 1. Cloner ou décompresser le projet
cd activite_firebase

# 2. Installer les dépendances
flutter pub get

# 3. Vérifier que google-services.json est bien dans android/app/

# 4. Lancer sur émulateur ou appareil Android
flutter run
```

**Prérequis :**
- Flutter SDK installé
- Android Studio ou VS Code avec l'extension Flutter
- Un émulateur Android ou un appareil physique connecté
- Un projet Firebase configuré avec Firestore activé
- Le fichier `google-services.json` placé dans `android/app/`
