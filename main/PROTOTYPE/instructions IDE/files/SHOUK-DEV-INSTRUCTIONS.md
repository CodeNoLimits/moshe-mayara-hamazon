# SHOUK - Instructions Développement
## Anti-Gravity + Cursor + Claude Code

---

## 🎯 PHILOSOPHIE ANTI-GRAVITY

**Principe**: Code que l'IA peut maintenir, modifier et étendre sans casser.

### Les 7 Règles Anti-Gravity

```
1. SINGLE RESPONSIBILITY   → 1 fichier = 1 fonction claire
2. EXPLICIT OVER IMPLICIT  → Pas de magie, tout est visible
3. DOCUMENTED INTERFACES   → Chaque fonction a sa docstring
4. SMALL FILES (<200 lignes) → Facile à remplacer entièrement
5. FLAT STRUCTURE          → Max 2 niveaux de dossiers
6. TYPED EVERYTHING        → TypeScript/Python types partout
7. TEST ALONGSIDE CODE     → fichier.ts + fichier.test.ts
```

---

## 📁 STRUCTURE PROJET SHOUK

```
shouk/
├── README.md                 # Vue d'ensemble projet
├── AGENTS.md                 # Instructions pour IA
├── HANDOVER.md              # État actuel + prochaines étapes
│
├── apps/
│   ├── mobile/              # React Native / Flutter
│   │   ├── src/
│   │   │   ├── screens/     # 1 fichier par écran
│   │   │   ├── components/  # UI réutilisables
│   │   │   ├── hooks/       # Logic hooks
│   │   │   ├── services/    # API calls
│   │   │   └── types/       # TypeScript types
│   │   └── package.json
│   │
│   └── admin/               # Next.js admin web
│       ├── src/
│       │   ├── pages/
│       │   ├── components/
│       │   └── lib/
│       └── package.json
│
├── api/                     # Backend FastAPI/NestJS
│   ├── src/
│   │   ├── routes/          # 1 fichier par ressource
│   │   ├── services/        # Business logic
│   │   ├── models/          # Database models
│   │   ├── schemas/         # Pydantic/Zod schemas
│   │   └── utils/           # Helpers
│   ├── tests/
│   └── requirements.txt
│
├── shared/                  # Code partagé
│   ├── types/               # Types communs
│   └── constants/           # Config partagée
│
└── docs/
    ├── api-spec.yaml        # OpenAPI spec
    ├── database-schema.sql  # Schema PostgreSQL
    └── wireframes/          # Images référence
```

---

## 📝 FICHIERS OBLIGATOIRES

### 1. README.md (Racine)

```markdown
# SHOUK - Application Commande Marché

## Quick Start
\`\`\`bash
# Backend
cd api && pip install -r requirements.txt && uvicorn main:app --reload

# Mobile
cd apps/mobile && npm install && npm start

# Admin
cd apps/admin && npm install && npm run dev
\`\`\`

## Architecture
- **Mobile**: React Native (iOS/Android)
- **Admin**: Next.js 14
- **API**: FastAPI + PostgreSQL
- **Intégrations**: WhatsApp Business API, Stripe

## Environnement
Copier `.env.example` → `.env` et remplir les clés.

## Équipe
- Mochet (Product Owner)
- [Dev names]
```

### 2. AGENTS.md (Instructions IA)

```markdown
# Instructions pour Agents IA (Cursor/Claude Code)

## Contexte Projet
SHOUK = App B2B commande fruits/légumes pour restaurateurs français.
Cible: Usage matinal (5h-8h), simplicité maximale.

## Design System
- Primary: #7B1041 (magenta)
- Accent: #D4688A (rose)
- Background: #FDF5F0 (beige-rose)
- Font: Poppins
- Border-radius: 15-25px

## Conventions Code

### Nommage
- Fichiers: kebab-case (product-card.tsx)
- Components: PascalCase (ProductCard)
- Functions: camelCase (getProducts)
- Constants: UPPER_SNAKE (API_BASE_URL)

### Structure Fichier React
\`\`\`tsx
// 1. Imports
// 2. Types/Interfaces
// 3. Component
// 4. Styles (si styled-components)
// 5. Export default
\`\`\`

### Structure Fichier Python
\`\`\`python
# 1. Imports stdlib
# 2. Imports third-party
# 3. Imports local
# 4. Constants
# 5. Types/Models
# 6. Functions/Classes
\`\`\`

## Règles Strictes
- [ ] Jamais de fichier > 200 lignes
- [ ] Toujours typer les paramètres et retours
- [ ] Docstring obligatoire sur fonctions publiques
- [ ] Test unitaire pour chaque service
- [ ] Pas de any/Any sauf cas exceptionnels documentés

## Commandes Utiles
\`\`\`bash
# Lancer tests
pytest api/tests/ -v

# Type check
mypy api/src/

# Lint
ruff check api/src/
\`\`\`
```

### 3. HANDOVER.md (État Projet)

```markdown
# SHOUK - État du Projet

## Dernière mise à jour: [DATE]

## ✅ Complété
- [ ] Prototype HTML 4 écrans
- [ ] Design system défini
- [ ] Specs fonctionnelles

## 🚧 En cours
- [ ] Setup projet
- [ ] Schema BDD

## ⏳ À faire
- [ ] API endpoints
- [ ] Mobile screens
- [ ] WhatsApp integration
- [ ] Stripe integration

## Blocages actuels
- Aucun

## Prochaines étapes prioritaires
1. Créer schema PostgreSQL
2. Setup FastAPI avec premiers endpoints
3. Screen Accueil mobile

## Notes techniques
[Ajouter notes au fur et à mesure]
```

---

## ⚙️ SETUP CURSOR

### 1. Installer Extensions
```
- Prettier
- ESLint
- Python (Microsoft)
- Pylance
- GitLens
```

### 2. Créer `.cursorrules` (racine projet)

```
# SHOUK Project Rules

## Language
- Réponds en français pour les commentaires/docs
- Code en anglais

## Stack
- Backend: Python 3.11+ avec FastAPI
- Frontend: TypeScript strict
- Mobile: React Native avec Expo

## Style
- Fichiers < 200 lignes
- Functions < 30 lignes
- Typage strict partout
- Docstrings Google style

## Patterns
- Repository pattern pour BDD
- Service layer pour business logic
- Hooks pour state management React

## Ne jamais faire
- console.log en prod (use logger)
- any/Any sans justification
- Mutations directes d'état
- SQL brut (use ORM)

## Toujours faire
- Error handling explicite
- Input validation (Pydantic/Zod)
- Types sur tous les params
- Tests pour services
```

### 3. Workflow Cursor

```bash
# Ouvrir projet
cursor shouk/

# Commandes Cursor (Cmd+K)
"Create FastAPI endpoint for products CRUD"
"Add TypeScript types for Order model"
"Write unit test for calculateMargin function"
```

### 4. Prompts Cursor Efficaces

```
# Nouveau fichier
"Create api/src/routes/products.py with CRUD endpoints for products.
Use FastAPI, Pydantic schemas, async SQLAlchemy.
Follow the patterns in AGENTS.md."

# Modifier existant
"In product-card.tsx, add quantity selector with +/- buttons.
Use the design system colors from AGENTS.md."

# Debug
"This endpoint returns 500. Check the error and fix it.
Show me the corrected code with explanation."

# Refactor
"Split this file into smaller modules following Anti-Gravity rules.
Each file should have single responsibility."
```

---

## 🤖 SETUP CLAUDE CODE

### 1. Installation

```bash
# macOS/Linux
npm install -g @anthropic-ai/claude-code

# Vérifier
claude --version
```

### 2. Configuration

```bash
# Dans le dossier projet
cd shouk/

# Init Claude Code
claude init

# Ou directement
claude
```

### 3. Commandes Claude Code

```bash
# Mode interactif
claude

# Commande directe
claude "create the database schema for SHOUK"

# Avec fichier contexte
claude --context AGENTS.md "add order validation logic"

# Review code
claude review api/src/services/order_service.py
```

### 4. Prompts Claude Code Efficaces

```bash
# Bootstrap projet
claude "Setup FastAPI project structure for SHOUK following 
the Anti-Gravity architecture in AGENTS.md. Create:
- main.py entry point
- routes/ folder with products.py
- services/ folder with product_service.py
- models/ folder with product.py
- schemas/ folder with product_schema.py"

# Générer schema BDD
claude "Create PostgreSQL schema for SHOUK with tables:
users, products, orders, order_lines, suppliers, documents.
Add proper indexes and foreign keys. Output as migration file."

# Créer composant
claude "Create React Native ProductCard component matching
the design in prototype. Use styled-components, TypeScript,
colors from design system (#7B1041, #D4688A, #FFE8EC)."

# Intégration WhatsApp
claude "Create WhatsApp webhook handler that:
1. Receives incoming messages
2. Parses text/audio/image
3. Extracts products and quantities
4. Creates pre-order in database
Use FastAPI, include error handling and logging."
```

---

## 🔄 WORKFLOW DÉVELOPPEMENT

### Phase 1: Setup (2h)

```bash
# 1. Créer structure
mkdir -p shouk/{apps/{mobile,admin},api/{src/{routes,services,models,schemas},tests},shared,docs}

# 2. Init git
cd shouk && git init

# 3. Créer fichiers obligatoires
touch README.md AGENTS.md HANDOVER.md .cursorrules

# 4. Copier le prototype
cp shouk-prototype.html docs/wireframes/

# 5. Init backend
cd api
python -m venv venv
source venv/bin/activate
pip install fastapi uvicorn sqlalchemy asyncpg pydantic python-dotenv
pip freeze > requirements.txt
```

### Phase 2: Database (2h)

```bash
# Avec Claude Code
claude "Generate PostgreSQL schema for SHOUK. Tables needed:
- users (id, email, phone, company_name, type, address, created_at)
- products (id, sku, name, category, origin, unit, buy_price, sell_price, stock, image_url)
- orders (id, user_id, status, source, total, margin, created_at)
- order_lines (id, order_id, product_id, quantity, unit_price, line_total)
- suppliers (id, name, phone, email, products)
- documents (id, order_id, type, pdf_url, sent_at)

Include indexes and constraints. Output as docs/database-schema.sql"
```

### Phase 3: API Core (4h)

```bash
# Avec Cursor - ouvrir projet et Cmd+K:

"Create api/src/main.py FastAPI app with CORS, error handling, and routes registration"

"Create api/src/models/product.py SQLAlchemy model for products table"

"Create api/src/schemas/product.py Pydantic schemas: ProductCreate, ProductUpdate, ProductResponse"

"Create api/src/services/product_service.py with async CRUD operations"

"Create api/src/routes/products.py with GET/POST/PUT/DELETE endpoints"
```

### Phase 4: Mobile Screens (6h)

```bash
# Setup React Native
npx create-expo-app apps/mobile --template blank-typescript
cd apps/mobile

# Avec Cursor:
"Create src/screens/HomeScreen.tsx matching the prototype accueil design"

"Create src/components/ProductCard.tsx reusable component"

"Create src/components/BottomNav.tsx navigation component"

"Create src/services/api.ts with axios instance and product methods"

"Create src/hooks/useProducts.ts custom hook for product state"
```

### Phase 5: Admin Web (4h)

```bash
# Setup Next.js
npx create-next-app apps/admin --typescript --tailwind
cd apps/admin

# Avec Cursor:
"Create app/page.tsx dashboard with KPIs cards"

"Create app/orders/page.tsx pre-orders list with validation"

"Create components/OrderCard.tsx with margin display and actions"
```

---

## 📋 CHECKLIST QUALITÉ

Avant chaque commit:

```bash
# Backend
cd api
ruff check src/          # Lint
mypy src/                # Types
pytest tests/ -v         # Tests

# Frontend
cd apps/mobile
npm run lint             # ESLint
npm run typecheck        # TypeScript
npm test                 # Jest
```

---

## 🚀 COMMANDES RAPIDES

```bash
# Démarrer tout (3 terminaux)
# Terminal 1 - API
cd shouk/api && source venv/bin/activate && uvicorn src.main:app --reload

# Terminal 2 - Mobile
cd shouk/apps/mobile && npm start

# Terminal 3 - Admin
cd shouk/apps/admin && npm run dev
```

---

## 💡 TIPS PRODUCTIVITÉ

### Cursor
- `Cmd+K` : Générer/modifier code
- `Cmd+L` : Chat avec contexte fichier
- `Cmd+Shift+K` : Inline edit
- Sélectionne du code avant Cmd+K pour contexte précis

### Claude Code
- `claude` sans args = mode interactif (meilleur pour itération)
- `--context FILE` = donne du contexte
- `claude review FILE` = review de code
- `claude fix FILE` = corriger erreurs

### Anti-Gravity
- Si fichier > 200 lignes → split immédiatement
- Si fonction > 30 lignes → extract helper
- Si tu copies du code → créer composant/util
- Si IA galère → fichier trop gros ou mal structuré

---

**Go build! 🍅🥕🍆**
