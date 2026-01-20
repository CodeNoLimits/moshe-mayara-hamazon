# AGENTS.md - Instructions IA pour SHOUK

> Ce fichier guide Cursor, Claude Code, et tout agent IA travaillant sur ce projet.

---

## 🎯 Contexte Projet

**SHOUK** = Application B2B de commande de fruits et légumes pour le marché français.

### Utilisateurs
- **Clients**: Restaurateurs, hôtels (commandent via app ou WhatsApp)
- **Admin**: Valide commandes, gère prix, calcule marges
- **Préparateur**: Prépare physiquement les commandes
- **Livreur**: Livre avec signature/photo

### Contrainte Critique
Usage principal: **5h-8h du matin** → Performance et simplicité maximales.

---

## 🎨 Design System

### Couleurs
```css
--primary-dark: #7B1041;      /* Magenta foncé - headers, CTA */
--primary-medium: #9E2761;    /* Magenta - hover states */
--accent-pink: #D4688A;       /* Rose vif - accents, secondary */
--light-pink: #F5C6D0;        /* Rose clair - inputs, borders */
--very-light-pink: #FFE8EC;   /* Rose très clair - cards, backgrounds */
--background: #FDF5F0;        /* Beige rosé - page background */
--success: #4CAF50;           /* Vert - marge positive, validation */
--danger: #E53935;            /* Rouge - erreurs, refus */
--text-dark: #2D1F24;         /* Texte principal */
```

### Typographie
```css
font-family: 'Poppins', sans-serif;
/* Weights: 400 (body), 500 (medium), 600 (semibold), 700 (bold) */
```

### Espacements & Arrondis
```css
--radius-sm: 8px;
--radius-md: 15px;
--radius-lg: 25px;
--radius-pill: 9999px;

--spacing-xs: 4px;
--spacing-sm: 8px;
--spacing-md: 16px;
--spacing-lg: 24px;
--spacing-xl: 32px;
```

### Composants UI
- **Boutons**: Pills arrondis (border-radius: 25px), padding 15px 25px
- **Cards**: Fond #FFE8EC, radius 15px, shadow subtle
- **Inputs**: Fond #F5C6D0, radius 25px, no border
- **Navigation**: Footer fixe, 4 tabs, fond #7B1041

---

## 🏗️ Architecture

### Stack Technique
```
Backend:  Python 3.11+ / FastAPI / SQLAlchemy / PostgreSQL
Mobile:   React Native / Expo / TypeScript
Admin:    Next.js 14 / TypeScript / Tailwind
```

### Structure Dossiers
```
shouk/
├── api/src/
│   ├── routes/      # 1 fichier = 1 ressource (products.py, orders.py)
│   ├── services/    # Business logic (product_service.py)
│   ├── models/      # SQLAlchemy models
│   ├── schemas/     # Pydantic schemas
│   └── utils/       # Helpers, constants
├── apps/mobile/src/
│   ├── screens/     # 1 fichier = 1 écran
│   ├── components/  # UI réutilisables
│   ├── hooks/       # Custom hooks
│   ├── services/    # API calls
│   └── types/       # TypeScript types
└── apps/admin/
    └── [Next.js App Router structure]
```

---

## 📏 Conventions Code

### Nommage
| Type | Convention | Exemple |
|------|------------|---------|
| Fichiers | kebab-case | `product-card.tsx` |
| Components | PascalCase | `ProductCard` |
| Functions | camelCase | `getProducts()` |
| Constants | UPPER_SNAKE | `API_BASE_URL` |
| Types/Interfaces | PascalCase | `Product`, `OrderStatus` |
| DB tables | snake_case | `order_lines` |
| DB columns | snake_case | `created_at` |

### Structure Fichier TypeScript/React
```tsx
// 1. Imports (React, libs, local)
import React from 'react';
import { View, Text } from 'react-native';
import { useProducts } from '../hooks/useProducts';
import { Product } from '../types';

// 2. Types/Interfaces
interface ProductCardProps {
  product: Product;
  onAdd: (id: string) => void;
}

// 3. Component
export function ProductCard({ product, onAdd }: ProductCardProps) {
  // hooks first
  // handlers
  // render
  return (
    <View>
      <Text>{product.name}</Text>
    </View>
  );
}

// 4. Styles (si styled-components ou StyleSheet)
const styles = StyleSheet.create({
  container: { /* ... */ }
});
```

### Structure Fichier Python
```python
"""
Module description.
"""
# 1. Stdlib imports
from datetime import datetime
from typing import Optional, List

# 2. Third-party imports
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession

# 3. Local imports
from ..models.product import Product
from ..schemas.product import ProductCreate, ProductResponse
from ..services.product_service import ProductService

# 4. Constants
ITEMS_PER_PAGE = 20

# 5. Router/Functions
router = APIRouter(prefix="/products", tags=["products"])

@router.get("/", response_model=List[ProductResponse])
async def get_products(
    skip: int = 0,
    limit: int = ITEMS_PER_PAGE,
    db: AsyncSession = Depends(get_db)
) -> List[ProductResponse]:
    """
    Récupère la liste des produits avec pagination.
    
    Args:
        skip: Nombre d'items à sauter
        limit: Nombre max d'items à retourner
        db: Session base de données
        
    Returns:
        Liste de produits
    """
    service = ProductService(db)
    return await service.get_all(skip=skip, limit=limit)
```

---

## ⚠️ Règles Strictes

### TOUJOURS
- [ ] Fichiers < 200 lignes
- [ ] Functions < 30 lignes  
- [ ] Typer TOUS les paramètres et retours
- [ ] Docstring sur fonctions publiques
- [ ] Gestion d'erreur explicite (try/except, error boundaries)
- [ ] Validation des inputs (Pydantic côté API, Zod côté front)
- [ ] Tests pour chaque service

### JAMAIS
- [ ] `any` / `Any` sans commentaire justificatif
- [ ] `console.log` en prod (utiliser logger)
- [ ] SQL brut (utiliser ORM)
- [ ] Secrets en dur (utiliser .env)
- [ ] Mutations directes d'état React
- [ ] Fichier sans types

---

## 🗄️ Modèles de Données

### Product
```typescript
interface Product {
  id: string;
  sku: string;
  name: string;
  category: string;
  origin: string;           // Provenance
  unit: 'kg' | 'piece' | 'crate';
  buyPrice: number;         // Prix d'achat
  sellPrice: number;        // Prix de vente
  stock: number;
  minStock: number;
  maxStock: number;
  imageUrl?: string;
  seasonStart?: string;     // MM-DD
  seasonEnd?: string;
  createdAt: Date;
  updatedAt: Date;
}
```

### Order
```typescript
interface Order {
  id: string;
  userId: string;
  status: 'draft' | 'pending' | 'validated' | 'preparing' | 'ready' | 'delivered';
  source: 'app' | 'whatsapp';
  lines: OrderLine[];
  total: number;
  margin: number;
  deliveryDate: Date;
  deliveryAddress: string;
  notes?: string;
  createdAt: Date;
  validatedAt?: Date;
  deliveredAt?: Date;
}

interface OrderLine {
  id: string;
  orderId: string;
  productId: string;
  quantity: number;
  unit: string;
  unitBuyPrice: number;
  unitSellPrice: number;
  lineTotal: number;
  lineMargin: number;
}
```

### User
```typescript
interface User {
  id: string;
  email: string;
  phone: string;           // WhatsApp
  companyName?: string;
  type: 'client' | 'admin' | 'preparer' | 'driver';
  address?: string;
  preferences: {
    sendVia: 'email' | 'whatsapp' | 'both';
    language: 'fr' | 'en';
  };
  createdAt: Date;
}
```

---

## 🔌 API Endpoints

### Products
```
GET    /api/products          # Liste avec pagination/filtres
GET    /api/products/:id      # Détail produit
POST   /api/products          # Créer (admin)
PUT    /api/products/:id      # Modifier (admin)
DELETE /api/products/:id      # Supprimer (admin)
GET    /api/products/daily    # Produits du jour
```

### Orders
```
GET    /api/orders            # Liste commandes
GET    /api/orders/:id        # Détail commande
POST   /api/orders            # Créer commande
PUT    /api/orders/:id        # Modifier
PATCH  /api/orders/:id/status # Changer statut
POST   /api/orders/:id/validate  # Valider (admin)
POST   /api/orders/:id/refuse    # Refuser (admin)
```

### Documents
```
GET    /api/orders/:id/documents     # Liste documents commande
POST   /api/orders/:id/documents/bc  # Générer bon commande
POST   /api/orders/:id/documents/bl  # Générer bon livraison
POST   /api/orders/:id/documents/invoice # Générer facture
```

### WhatsApp Webhook
```
POST   /api/webhooks/whatsapp  # Recevoir messages
```

---

## 🧪 Tests

### Nommage fichiers tests
```
product_service.py      → product_service_test.py
ProductCard.tsx         → ProductCard.test.tsx
```

### Structure test Python
```python
import pytest
from ..services.product_service import ProductService

class TestProductService:
    """Tests pour ProductService."""
    
    @pytest.fixture
    def service(self, db_session):
        return ProductService(db_session)
    
    async def test_get_all_returns_products(self, service):
        """get_all retourne une liste de produits."""
        result = await service.get_all()
        assert isinstance(result, list)
    
    async def test_create_product_success(self, service):
        """create crée un produit avec les bons champs."""
        data = ProductCreate(name="Tomates", sku="TOM001", ...)
        result = await service.create(data)
        assert result.name == "Tomates"
```

---

## 🛠️ Commandes Utiles

```bash
# Backend
cd api
source venv/bin/activate
uvicorn src.main:app --reload      # Dev server
pytest tests/ -v                    # Tests
ruff check src/                     # Lint
mypy src/                          # Type check

# Mobile
cd apps/mobile
npm start                          # Expo dev
npm test                           # Jest
npm run lint                       # ESLint

# Admin
cd apps/admin
npm run dev                        # Next.js dev
npm run build                      # Build prod
npm run lint                       # ESLint
```

---

## 📚 Références

- Prototype: `docs/wireframes/shouk-prototype.html`
- Specs: `docs/specs/` (cahier des charges, fonctionnalités)
- API Spec: `docs/api-spec.yaml`
- DB Schema: `docs/database-schema.sql`

---

*Dernière mise à jour: Novembre 2025*
