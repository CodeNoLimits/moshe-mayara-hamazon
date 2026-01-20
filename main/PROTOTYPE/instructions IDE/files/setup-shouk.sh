#!/bin/bash

# SHOUK Project Bootstrap Script
# Usage: chmod +x setup-shouk.sh && ./setup-shouk.sh

set -e

echo "🍅 Creating SHOUK project structure..."

# Create root directory
mkdir -p shouk
cd shouk

# Create directory structure
mkdir -p apps/mobile/src/{screens,components,hooks,services,types}
mkdir -p apps/admin/src/{app,components,lib}
mkdir -p api/src/{routes,services,models,schemas,utils}
mkdir -p api/tests
mkdir -p shared/{types,constants}
mkdir -p docs/wireframes

# Create root files
cat > README.md << 'EOF'
# SHOUK - Application Commande Marché

## Quick Start

```bash
# Backend
cd api && pip install -r requirements.txt && uvicorn src.main:app --reload

# Mobile
cd apps/mobile && npm install && npm start

# Admin
cd apps/admin && npm install && npm run dev
```

## Architecture
- **Mobile**: React Native (iOS/Android)
- **Admin**: Next.js 14
- **API**: FastAPI + PostgreSQL
- **Intégrations**: WhatsApp Business API, Stripe

## Environnement
Copier `.env.example` → `.env` et remplir les clés.
EOF

cat > .cursorrules << 'EOF'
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
EOF

cat > HANDOVER.md << 'EOF'
# SHOUK - État du Projet

## Dernière mise à jour: $(date +%Y-%m-%d)

## ✅ Complété
- [x] Prototype HTML 4 écrans
- [x] Design system défini
- [x] Specs fonctionnelles
- [x] Structure projet

## 🚧 En cours
- [ ] Schema BDD
- [ ] API endpoints de base

## ⏳ À faire
- [ ] Mobile screens
- [ ] Admin dashboard
- [ ] WhatsApp integration
- [ ] Stripe integration

## Prochaines étapes prioritaires
1. Créer schema PostgreSQL
2. Setup FastAPI avec CRUD products
3. Screen Accueil mobile
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
venv/
__pycache__/
*.pyc

# Environment
.env
.env.local
.env.*.local

# Build
dist/
build/
.next/
*.egg-info/

# IDE
.idea/
.vscode/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log
logs/

# Test coverage
coverage/
.coverage
htmlcov/
EOF

# Create .env.example
cat > .env.example << 'EOF'
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/shouk

# API
API_SECRET_KEY=your-secret-key-here
API_DEBUG=true

# WhatsApp Business API
WHATSAPP_TOKEN=your-whatsapp-token
WHATSAPP_PHONE_ID=your-phone-id
WHATSAPP_VERIFY_TOKEN=your-verify-token

# Stripe
STRIPE_SECRET_KEY=sk_test_...
STRIPE_WEBHOOK_SECRET=whsec_...

# Email (SendGrid/Mailgun)
EMAIL_API_KEY=your-email-api-key
EMAIL_FROM=noreply@shouk.fr
EOF

# Backend setup
cd api

cat > requirements.txt << 'EOF'
fastapi>=0.104.0
uvicorn[standard]>=0.24.0
sqlalchemy>=2.0.0
asyncpg>=0.29.0
pydantic>=2.5.0
pydantic-settings>=2.1.0
python-dotenv>=1.0.0
python-multipart>=0.0.6
httpx>=0.25.0
pytest>=7.4.0
pytest-asyncio>=0.21.0
ruff>=0.1.0
mypy>=1.7.0
EOF

cat > src/__init__.py << 'EOF'
EOF

cat > src/main.py << 'EOF'
"""
SHOUK API - Point d'entrée principal.
"""
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="SHOUK API",
    description="API pour l'application de commande marché SHOUK",
    version="0.1.0"
)

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # À restreindre en prod
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/health")
async def health_check():
    """Vérification santé de l'API."""
    return {"status": "healthy", "service": "shouk-api"}

# TODO: Ajouter routes
# from .routes import products, orders, users
# app.include_router(products.router)
# app.include_router(orders.router)
# app.include_router(users.router)
EOF

cd ..

echo "✅ Project structure created!"
echo ""
echo "📁 Structure:"
find . -type d | head -20
echo ""
echo "🚀 Next steps:"
echo "1. cd shouk"
echo "2. Copy AGENTS.md to root"
echo "3. Copy prototype to docs/wireframes/"
echo "4. Setup Python venv: cd api && python -m venv venv && source venv/bin/activate && pip install -r requirements.txt"
echo "5. Open in Cursor: cursor ."
echo ""
echo "🍅🥕🍆 Happy coding!"
