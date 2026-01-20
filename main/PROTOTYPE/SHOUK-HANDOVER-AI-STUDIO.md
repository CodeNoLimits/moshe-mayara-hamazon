# SHOUK - Handover pour Google AI Studio

## 📋 Résumé du Projet

**SHOUK** est une application mobile B2B de prise de commande pour les marchés de fruits et légumes en France. Elle cible les restaurateurs, hôtels et commerces qui commandent actuellement par WhatsApp.

---

## 🎯 Objectif Principal

Digitaliser le cycle complet : **Commande WhatsApp → Validation admin → Achats fournisseurs → Préparation → Livraison → Facturation → Suivi rentabilité**

---

## 👥 Utilisateurs Cibles

1. **Clients** (restaurateurs, hôtels) : Passent commandes via app ou WhatsApp
2. **Admin/Commercial** : Valide commandes, ajuste prix, calcule marges
3. **Préparateur** : Prépare les commandes physiquement
4. **Livreur** : Effectue les livraisons avec signature/photo

---

## 🎨 Design System

### Palette Couleurs
```
Primary Dark:     #7B1041 (bordeaux/magenta foncé)
Primary Medium:   #9E2761 (magenta)
Accent Pink:      #D4688A (rose vif)
Light Pink:       #F5C6D0 (rose clair)
Very Light Pink:  #FFE8EC (rose très clair)
Background:       #FDF5F0 (beige rosé)
Success:          #4CAF50 (vert)
Danger:           #E53935 (rouge)
```

### Typographie
- Font: Poppins (Google Fonts)
- Weights: 400 (regular), 500 (medium), 600 (semibold), 700 (bold)

### UI Components
- Border-radius: 15-25px (arrondis généreux)
- Boutons: Pills arrondis (border-radius: 25px)
- Cards: Fond rose très clair, coins arrondis
- Navigation: Footer fixe avec 4 onglets

---

## 📱 Écrans Principaux (MVP)

### 1. Accueil Client
- Carousel "Produits du jour" (photos fruits/légumes)
- Barre de recherche avec bouton vocal
- Bouton "Commander comme hier"
- Bouton "Mes favoris"
- Navigation: Accueil | Catalogue | Commandes | Factures

### 2. Catalogue / Panier
- Filtres: Catégorie, Provenance, Conditionnement
- Liste produits avec: photo, nom, prix/kg, bouton +
- Mode grille ou liste

### 3. Récapitulatif Commande
- Liste produits avec quantités (badge "2x", "1x")
- Infos livraison (adresse, téléphone)
- Sous-total et frais livraison
- Bouton "Envoyer commande"

### 4. Pré-commande Admin
- Source de la commande (app/WhatsApp)
- Liste items avec quantités éditables
- Calcul marge en temps réel
- Zone commentaires
- Boutons Valider / Refuser

---

## 🔧 Fonctionnalités Clés MVP

### Ingestion WhatsApp
- API WhatsApp Business Cloud
- Reconnaissance texte, audio (transcription), images (OCR)
- NLP client-spécifique (apprentissage synonymes)

### Gestion Commandes
- Workflow: Pré-commande → Validation → Préparation → Prête → Livrée
- Calcul marge instantané (prix achat vs vente)
- Substitutions produits

### Documents
- Génération PDF: Bon de commande, Bon de livraison, Facture
- Envoi automatique email + WhatsApp
- Templates personnalisables

### Achats du Jour
- Agrégation automatique par produit
- Association fournisseurs
- Envoi commande fournisseur WhatsApp/email

---

## 🏗️ Stack Technique Recommandé

```
Backend:        Node.js (NestJS) ou Python (FastAPI)
Base de données: PostgreSQL
Frontend Mobile: Flutter ou React Native
Admin Web:      React (Next.js)
Intégrations:   WhatsApp Business API, Stripe, SendGrid/Mailgun
IA/NLP:         OpenAI API ou modèle spécialisé
Hébergement:    AWS/GCP avec auto-scaling
```

---

## 📊 Entités Base de Données

```
Users (clients, admins, livreurs)
Products (sku, variants, photos)
PriceHistory (achat/vente)
Orders (status, source: app/WhatsApp)
OrderLines (product, qty, prix_achat, prix_vente)
StockMovements (in/out/adjust)
Suppliers
Documents (BC, BL, Invoice)
ClientTermMappings (terme_client → product_id)
```

---

## 📅 Planning Estimé

| Phase | Durée | Contenu |
|-------|-------|---------|
| Phase 0 | 1-2 sem | Specs finales + Wireframes |
| Phase 1 MVP | 8-12 sem | Core features |
| Phase 2 | 6-10 sem | NLP avancé + automatisations |
| Tests/Pilote | 2-4 sem | Validation client |

---

## ⚠️ Points d'Attention

1. **Performance matin** : Pic d'usage 5h-8h, infrastructure doit tenir
2. **NLP robuste** : Clients parlent en langage naturel ("les tomates comme d'hab")
3. **Conformité factures** : Mentions légales françaises obligatoires
4. **Offline mode** : Préparateurs au marché sans réseau stable

---

## 🔗 Fichiers Fournis

- `shouk-prototype.html` - Prototype interactif 4 écrans
- Cahier des charges complet (15+ fonctionnalités)
- Wireframes descriptifs (14 écrans)
- Liste fonctionnalités détaillée

---

## 💡 Instructions pour Gemini/AI Studio

Pour continuer le développement avec Google AI Studio:

1. **Charger le prototype HTML** comme référence visuelle
2. **Demander la génération des écrans supplémentaires** (Dashboard, Livreur, Stock)
3. **Créer l'API spec OpenAPI** basée sur les entités listées
4. **Générer les composants Flutter/React Native** pour chaque écran
5. **Implémenter le flow WhatsApp** avec webhook handlers

### Prompts suggérés:

```
"Génère le schéma PostgreSQL complet pour l'application SHOUK 
basé sur les entités: Users, Products, Orders, OrderLines, 
Suppliers, Documents, StockMovements, ClientTermMappings"
```

```
"Crée un composant React Native pour la liste produits avec:
- Photo produit
- Nom et prix
- Bouton ajouter avec animation
- Style rose/magenta selon le design system fourni"
```

```
"Implémente le webhook WhatsApp Business API qui:
1. Reçoit les messages texte/audio/image
2. Transcrit l'audio via Whisper
3. Extrait les produits et quantités avec NLP
4. Crée une pré-commande en base"
```

---

**Projet par**: Mochet (via David DreamNova)
**Date**: Novembre 2025
