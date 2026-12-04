# Diagramme de cas d'utilisation — AFRICA BUSINESS SARL

> **Projet :** Informatisation de la gestion d'AFRICA BUSINESS SARL  
> **Livrable :** Modélisation UML — Section 1.3.2  
> **Auteur :** Eric AGUE  
> **Discipline :** Génie logiciel

---

## Table des matières

1. [Tableau des fonctionnalités attendues](#1-tableau-des-fonctionnalités-attendues)
2. [Relations UML entre « Enregistrer une vente » et « Gérer une facture »](#2-relations-uml-entre-enregistrer-une-vente-et-gérer-une-facture)
3. [Diagramme de cas d'utilisation](#3-diagramme-de-cas-dutilisation)
4. [Description des acteurs](#4-description-des-acteurs)
5. [Description des cas d'utilisation](#5-description-des-cas-dutilisation)
6. [Justification des relations `<<include>>`](#6-justification-des-relations-include)
7. [Matrice acteur / cas d'utilisation](#7-matrice-acteur--cas-dutilisation)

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

> ✅ **Réponse retenue : relation `<<include>>`.**
>
> **Justification.** Dans le scénario décrit par l'entreprise, chaque vente validée donne **obligatoirement** lieu à une facture. La génération de la facture n'est pas une option, elle fait partie du processus normal de vente. Le cas « Enregistrer une vente » inclut donc systématiquement le cas « Gérer une facture ». On utilise `<<include>>` lorsque le cas inclus est **obligatoire** et fait partie du comportement de base.
>
> La relation `<<extend>>` serait utilisée si la facture n'était générée que dans certains cas particuliers (par exemple, seulement à la demande du client ou seulement au-delà d'un certain montant). Ce n'est pas le cas ici.

**Schéma de la relation :**

```text
Enregistrer une vente  ──<<include>>──▶  Gérer une facture
Enregistrer une vente  ──<<include>>──▶  Vérifier la disponibilité en stock



## Lien du diagramme de cas d'utilisation : 
