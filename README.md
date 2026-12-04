# Diagramme de cas d'utilisation — AFRICA BUSINESS SARL

**Projet :** Informatisation de la gestion d'AFRICA BUSINESS SARL  
**Livrable :** Modélisation UML — Section 1.3.2  
**Auteur :** Eric AGUE  
**Discipline :** Génie logiciel

---

## 1. Tableau des fonctionnalités attendues

Avant de dessiner le diagramme de cas d'utilisation, il faut lister clairement ce que le système doit permettre de faire. Le tableau ci-dessous présente les fonctionnalités regroupées par domaine, avec l'acteur principal concerné.

| N° | Fonctionnalité | Acteur principal | Acteurs secondaires |
|:--:|----------------|------------------|---------------------|
| **F1** | S'authentifier | Tous les acteurs internes | Administrateur |
| **F2** | Gérer les clients | Commercial | Direction Générale |
| **F3** | Consulter l'historique d'un client | Commercial | Comptabilité |
| **F4** | Gérer les produits | Responsable Magasin | Achats |
| **F5** | Consulter le stock | Responsable Magasin | Commercial, Direction Générale |
| **F6** | Enregistrer une vente | Commercial | Magasin, Comptabilité |
| **F7** | Vérifier la disponibilité en stock | Commercial | Magasin |
| **F8** | Générer une facture | Commercial | Comptabilité |
| **F9** | Enregistrer un paiement | Comptabilité | Commercial |
| **F10** | Consulter les factures impayées | Comptabilité | Direction Générale |
| **F11** | Gérer les fournisseurs | Achats | Magasin |
| **F12** | Passer une commande fournisseur | Achats | Magasin |
| **F13** | Réceptionner une commande | Magasin | Achats |
| **F14** | Gérer les employés | Ressources Humaines | Administrateur |
| **F15** | Gérer les comptes utilisateurs | Administrateur | Direction Générale |
| **F16** | Consulter les rapports de gestion | Direction Générale | Tous les services |
| **F17** | Sauvegarder et restaurer la base | Administrateur | Direction Générale |

> 💡 **À retenir.** La fonctionnalité **F6 (Enregistrer une vente)** inclut systématiquement **F7 (Vérifier le stock)** et **F8 (Générer une facture)**. C'est ce point que la question suivante demande de justifier.

---

## 2. Relations UML entre « Enregistrer une vente » et « Gérer une facture »

La question posée est la suivante : **quelles relations UML peut-on utiliser entre le cas d'utilisation « Enregistrer une vente » et le cas d'utilisation « Gérer une facture » ?**

Deux relations sont candidates : `<<include>>` et `<<extend>>`. Il faut choisir en fonction du comportement réel du système.

**Réponse retenue : relation `<<include>>`.**

**Justification.** Dans le scénario décrit par l'entreprise, chaque vente validée donne **obligatoirement** lieu à une facture. La génération de la facture n'est pas une option, elle fait partie du processus normal de vente. Le cas « Enregistrer une vente » inclut donc systématiquement le cas « Gérer une facture ». On utilise `<<include>>` lorsque le cas inclus est **obligatoire** et fait partie du comportement de base.

La relation `<<extend>>` serait utilisée si la facture n'était générée que dans certains cas particuliers (par exemple, seulement à la demande du client ou seulement au-delà d'un certain montant). Ce n'est pas le cas ici.

**Schéma de la relation :**

```text
Enregistrer une vente  ──<<include>>──▶  Gérer une facture
Enregistrer une vente  ──<<include>>──▶  Vérifier la disponibilité en stock
```

---

## 3. Liens des diagrammes

### Diagramme de cas d'utilisation

[Ouvrir le diagramme de cas d'utilisation dans Lucid](https://mcp-embed.lucid.app/lucidchart/afc7a7a2-73d8-4c77-9f07-0d29709b52ca/edit?viewport_loc=-100%2C309%2C5377%2C2846%2Cpage1&invitationId=inv_74812792-46f6-4b13-a1c9-8b19e225f9b4)

### Diagramme de classe

[Ouvrir le diagramme de classe dans Lucid](https://lucid.app/lucidchart/1a63d77a-39ff-4bda-81e0-14df4dfde7e9/edit?viewport_loc=-444%2C1056%2C5768%2C3053%2Cpage1&invitationId=inv_5f74c7a9-e4f3-44eb-8a02-5b5d5cb97a56)

---

## 4. Diagramme de classes — Présentation générale

Le diagramme de classes constitue le cœur de la modélisation orientée objet du système de gestion d'AFRICA BUSINESS SARL. Il décrit les **12 classes** identifiées à partir du cahier des charges, leurs **attributs**, leurs **méthodes**, ainsi que les **associations**, **multiplicités** et **compositions** qui les relient.

Ce diagramme servira directement de base pour la conception de la base de données relationnelle (MCD, MLD, MPD) et pour l'implémentation des modules métier de l'application.

> **Principe directeur.** Chaque classe correspond à une entité métier manipulée par l'entreprise : un client, un produit, une vente, une facture, un employé, etc. Les relations traduisent les règles de gestion énoncées dans le cahier des charges.

---

## 5. Liste des classes et de leurs membres

Le tableau ci-dessous présente, pour chacune des 12 classes, ses attributs (privés, précédés de `-`) et ses méthodes (publiques, précédées de `+`). Les attributs apparaissent toujours avant les méthodes, et une ligne de séparation visuelle distingue les deux compartiments dans le diagramme.

| Classe | Attributs | Méthodes |
|--------|-----------|----------|
| **Employe** | `- idEmploye : int`<br>`- nom : String`<br>`- prenoms : String`<br>`- adresse : String`<br>`- telephone : String`<br>`- fonction : String` | `+ seConnecter()`<br>`+ consulterRapport()` |
| **Service** | `- idService : int`<br>`- libelle : String` | `+ affecterEmploye()` |
| **Utilisateur** | `- idUtilisateur : int`<br>`- login : String`<br>`- motDePasse : String`<br>`- role : String` | `+ authentifier()`<br>`+ changerMotDePasse()` |
| **Client** | `- idClient : int`<br>`- nom : String`<br>`- prenoms : String`<br>`- adresse : String`<br>`- telephone : String`<br>`- email : String` | `+ ajouterClient()`<br>`+ modifierClient()` |
| **Fournisseur** | `- idFournisseur : int`<br>`- nom : String`<br>`- adresse : String`<br>`- telephone : String`<br>`- contact : String` | `+ ajouterFournisseur()` |
| **Produit** | `- idProduit : int`<br>`- reference : String`<br>`- designation : String`<br>`- prixAchat : float`<br>`- prixVente : float`<br>`- quantiteStock : int`<br>`- seuilAlerte : int` | `+ verifierStock()`<br>`+ mettreAJourStock()` |
| **Vente** | `- idVente : int`<br>`- dateVente : Date`<br>`- montantTotal : float` | `+ enregistrerVente()`<br>`+ calculerTotal()` |
| **LigneVente** | `- idLigne : int`<br>`- quantite : int`<br>`- prixUnitaire : float` | `+ calculerSousTotal()` |
| **Facture** | `- idFacture : int`<br>`- numero : String`<br>`- dateFacture : Date`<br>`- montantTotal : float`<br>`- statut : String` | `+ genererFacture()`<br>`+ calculerSolde()` |
| **Paiement** | `- idPaiement : int`<br>`- datePaiement : Date`<br>`- montant : float`<br>`- modePaiement : String` | `+ enregistrerPaiement()` |
| **CommandeFournisseur** | `- idCommande : int`<br>`- dateCommande : Date`<br>`- statut : String` | `+ passerCommande()`<br>`+ receptionner()` |
| **LigneCommande** | `- idLigneCommande : int`<br>`- quantite : int`<br>`- prixUnitaire : float` | `+ calculerSousTotal()` |

> **Lecture.** Les attributs sont privés pour garantir l'encapsulation : ils ne sont accessibles qu'à travers les méthodes publiques de la classe. Les méthodes portent les responsabilités métier : ajouter un client, vérifier le stock, générer une facture, enregistrer un paiement, etc.

---

## 6. Tableau des relations

Le tableau ci-dessous liste les **10 relations** du diagramme, avec leur type, leurs cardinalités et leur libellé. L'ordre respecte celui du cahier des charges.

| N° | Classe source | Relation | Classe cible | Cardinalité source | Cardinalité cible |
|:--:|---------------|----------|--------------|:------------------:|:-----------------:|
| 1 | Employe | appartient | Service | `1..*` | `1` |
| 2 | Employe | possede | Utilisateur | `1` | `1` |
| 3 | Client | passe | Vente | `1` | `0..*` |
| 4 | Vente | contient (composition) | LigneVente | `1` | `1..*` |
| 5 | Produit | concerne | LigneVente | `1` | `0..*` |
| 6 | Vente | donne lieu | Facture | `1` | `1` |
| 7 | Facture | recoit | Paiement | `1` | `0..*` |
| 8 | Fournisseur | recoit | CommandeFournisseur | `1` | `0..*` |
| 9 | CommandeFournisseur | contient (composition) | LigneCommande | `1` | `1..*` |
| 10 | Produit | concerne | LigneCommande | `1` | `0..*` |

> **Lecture.** Les cardinalités se lisent de la façon suivante. Un Employé appartient à un seul Service, mais un Service peut contenir plusieurs Employés (`1..*`). Un Client passe zéro ou plusieurs Ventes (`0..*`). Une Vente contient une ou plusieurs Lignes de vente (`1..*`), et chaque Ligne de vente est rattachée à exactement une Vente. Une Vente donne lieu à exactement une Facture, mais une Facture peut recevoir zéro ou plusieurs Paiements.

---

## 7. Justification des compositions

Deux relations du diagramme sont des **compositions** et non de simples associations : la relation entre **Vente** et **LigneVente**, et la relation entre **CommandeFournisseur** et **LigneCommande**.

**Composition entre Vente et LigneVente.**

Une ligne de vente n'a aucune existence propre en dehors de la vente à laquelle elle appartient. Si la vente est supprimée, ses lignes disparaissent également. C'est la définition même de la composition : le conteneur (Vente) contrôle le cycle de vie du contenu (LigneVente). On utilise donc le losange plein du côté de la Vente, avec la syntaxe `*--` en PlantUML.

**Composition entre CommandeFournisseur et LigneCommande.**

Le raisonnement est identique. Une ligne de commande fournisseur n'existe que rattachée à une commande fournisseur. Si la commande est annulée ou supprimée, ses lignes le sont aussi. Le losange plein est placé du côté de la CommandeFournisseur.

**Pourquoi pas une simple association ?**

Une association simple (`--`) aurait signifié que la ligne peut exister indépendamment de son entête, ce qui n'est pas le cas ici. La composition traduit fidèlement la règle de gestion : « une ligne n'existe pas sans son entête ».

---

## 8. Règles de gestion traduites en UML

Le tableau ci-dessous met en correspondance les règles de gestion énoncées dans le cahier des charges et leur traduction dans le diagramme de classes.

| Règle de gestion | Traduction UML |
|------------------|----------------|
| Chaque employé possède un nom, des prénoms, un identifiant, une adresse, un téléphone et une fonction | Attributs de la classe `Employe` |
| Les clients peuvent acheter plusieurs produits | Association `Client (1) — (0..*) Vente` et `Vente (1) *-- (1..*) LigneVente` |
| Une vente peut concerner plusieurs produits | Composition `Vente (1) *-- (1..*) LigneVente` et association `Produit (1) — (0..*) LigneVente` |
| Une vente donne lieu à une facture | Association `Vente (1) — (1) Facture` |
| Les produits sont approvisionnés auprès des fournisseurs | Association `Fournisseur (1) — (0..*) CommandeFournisseur` |
| Le responsable du magasin doit connaître la quantité disponible en stock | Attribut `quantiteStock` et méthode `verifierStock()` de la classe `Produit` |
| Chaque employé possède un compte pour se connecter | Association `Employe (1) — (1) Utilisateur` |
| Un employé appartient à un service | Association `Employe (1..*) — (1) Service` |

> **Cohérence.** Chaque règle du cahier des charges trouve une traduction directe dans le diagramme. Aucune règle n'a été laissée de côté, et aucune classe n'a été ajoutée sans justification métier.

---

## 9. Synthèse du diagramme de classes

Le diagramme de classes compte **12 classes**, **10 relations** (dont **2 compositions**) et couvre l'ensemble des règles de gestion du cahier des charges. Il constitue la base directe de la conception de la base de données relationnelle et de l'implémentation des modules métier.



---

## 10. Diagramme de séquence

lien : https://lucid.app/lucidchart/bff5c30b-260c-41b6-b287-9d6612fcca64/edit?viewport_loc=-23%2C-674%2C2041%2C1080%2Cpage1&invitationId=inv_5ff67929-09c4-456d-88e1-b057ba59df09

## 11. Diagramme d'activité pour  l’approvisionnement des produits
lien : https://lucid.app/lucidchart/1b9676f3-034c-407f-8167-31576e2d073e/edit?viewport_loc=-3647%2C2%2C8624%2C3680%2Cpage1&invitationId=inv_8ca7da55-dbec-4d2c-9920-7abcedcc100d

## 12. Diagramme d'activité pour  l’enregistrement d’un paiement
lien : https://lucid.app/lucidchart/2ce4a1c7-e525-4e06-801a-d32d79306380/edit?viewport_loc=-3561%2C-1008%2C7980%2C3405%2Cpage1&invitationId=inv_80aab12d-a4a5-41b0-88a8-48e85a592a4d
## 13. Diagramme d'activité pour  la gestion d’une commande fournisseur

lien :https://lucid.app/lucidchart/c9c11f34-76d6-4ce8-98fc-998f805d7c41/edit?viewport_loc=-2094%2C-7%2C7190%2C3805%2Cpage1&invitationId=inv_dc9db37a-3777-4e65-8e50-f75b1fc7dbdf

## 13. Diagramme des composantes
 lien : https://lucid.app/lucidchart/02f80354-b904-427b-b788-25e5fb20e29a/edit?viewport_loc=-483%2C1%2C3968%2C2100%2Cpage1&invitationId=inv_64e2a43e-9d75-4878-8478-7c0a8ceb6ca6

## Diagramme de déploiement — Équipements nécessaires

Le cahier des charges ne demande pas de dessiner un diagramme de déploiement UML formel. Il demande de répondre à la question suivante : **quels sont les équipements nécessaires pour déployer le dispositif ?** Cette section présente donc une réponse textuelle structurée, avec un tableau récapitulatif des équipements, leur rôle et leurs caractéristiques minimales.

---

### 1. Principe général

Le dispositif est une **application web** accessible depuis un navigateur. Les postes clients n'ont donc pas besoin d'installer de logiciel lourd : ils se connectent au serveur d'application via le réseau local. Le serveur d'application communique avec le serveur de base de données, qui stocke l'ensemble des données de l'entreprise.

Cette architecture présente trois avantages : elle est **simple à déployer**, elle **centralise les données** et elle **facilite les sauvegardes**.

---

### 2. Équipements côté utilisateurs

| Équipement | Rôle | Quantité indicative |
|------------|------|:-------------------:|
| Postes de travail pour le service Commercial | Saisie des ventes, gestion des clients, génération des factures | 1 à 3 |
| Postes de travail pour le Magasin | Gestion des produits, suivi des stocks, réception des commandes | 1 à 2 |
| Postes de travail pour la Comptabilité | Enregistrement des paiements, suivi des factures impayées | 1 à 2 |
| Postes de travail pour la Direction Générale | Consultation des rapports et des tableaux de bord | 1 |
| Postes de travail pour les RH et les Achats | Gestion des employés, des fournisseurs et des commandes | 1 à 2 |
| Navigateur web à jour (Chrome, Firefox, Edge) | Accès à l'application | Sur chaque poste |

---

### 3. Équipements côté serveur

| Équipement | Rôle | Caractéristiques minimales |
|------------|------|----------------------------|
| Serveur d'application | Héberge l'application web et les modules métier | 4 cœurs, 8 Go RAM, 100 Go disque |
| Serveur de base de données | Héberge MySQL et stocke toutes les données | 4 cœurs, 16 Go RAM, 500 Go SSD |
| Système d'exploitation serveur | Linux (Ubuntu Server, Debian) ou Windows Server | Version LTS |
| Onduleur | Protège les serveurs contre les coupures de courant | Autonomie 30 minutes minimum |

---

### 4. Équipements réseau

| Équipement | Rôle |
|------------|------|
| Switch réseau | Relie les postes clients aux serveurs |
| Routeur | Accès Internet si nécessaire |
| Câblage Ethernet ou borne Wi-Fi | Connexion des postes au réseau |
| Pare-feu | Sécurise l'accès au système depuis l'extérieur |

---

### 5. Équipements de sauvegarde et de sécurité

| Équipement | Rôle |
|------------|------|
| Disque externe ou NAS | Sauvegarde quotidienne de la base de données |
| Logiciel de sauvegarde | Automatisation des sauvegardes planifiées |
| Antivirus | Protection des postes clients et des serveurs |
| Système de journalisation | Traçabilité des actions des utilisateurs |

---

### 6. Disposition logique des équipements

Les postes clients accèdent à l'application via un navigateur web et le réseau local. Le serveur d'application héberge les modules métier (gestion des clients, des ventes, des stocks, facturation, comptabilité) et communique avec le serveur de base de données. Le serveur de base de données stocke l'ensemble des données et reçoit les sauvegardes quotidiennes. Un onduleur protège les deux serveurs contre les coupures de courant.

```text
[Postes clients] ──► [Switch réseau] ──► [Serveur d'application] ──► [Serveur de base de données]
                                                │                              │
                                                ▼                              ▼
                                          [Pare-feu]                    [Sauvegarde NAS]


### Le MCD


LIEN :https://lucid.app/lucidchart/7255b3cc-8340-4a7e-9dad-8fded4fa6b9f/edit?viewport_loc=-1017%2C-5%2C6434%2C3405%2Cpage1&invitationId=inv_144fca6c-b463-4f7b-be88-3a4ac94e4873



### Le MLD

Lien :https://lucid.app/lucidchart/9aab5fad-be82-4e35-8b37-9567ca9cc93b/edit?viewport_loc=-86%2C-130%2C2275%2C1204%2Cpage1&invitationId=inv_aef78fa9-fecc-4179-aee8-d7342e8e919e

### Le MPD

Lien :https://lucid.app/lucidchart/11ab0afc-1afe-44a4-b70a-75c59a81c2fc/edit?viewport_loc=-74%2C-370%2C3320%2C1757%2Cpage1&invitationId=inv_1917f135-3287-4b01-b110-4e69cfa6c24c 

