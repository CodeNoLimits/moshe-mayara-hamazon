# PROMPTS GOOGLE STITCH - SHOUK APP

## 🔗 Accès: stitch.withgoogle.com

---

## PROMPT PRINCIPAL (Copier-coller dans Stitch)

```
Create a mobile food ordering app called "SHOUK" for a French wholesale fruit and vegetable market. The app connects restaurants and hotels with market vendors.

DESIGN SYSTEM:
- Primary color: Deep magenta #7B1041
- Secondary: Rose pink #D4688A  
- Background: Soft beige-pink #FDF5F0
- Light pink cards: #FFE8EC
- Font: Poppins, rounded and friendly
- Style: Generous border-radius (15-25px), pill-shaped buttons, soft shadows

GENERATE 4 MOBILE SCREENS:

SCREEN 1 - HOME:
- Gradient header (magenta) with "SHOUK" logo where O is a pomegranate icon
- Hamburger menu icon
- Section "Produits du jour" with horizontal scrolling product thumbnails (vegetables emojis)
- Search bar with pink background and search icon button
- Two full-width buttons: "Commander comme hier" (primary) and "Mes favoris" (secondary pink)
- Bottom navigation: Accueil (active), Catalogue, Commandes, Factures

SCREEN 2 - CATALOG:
- Same header
- Title "Panier"
- Filter chips: Catégorie, Provenance, Conditionnement
- Product list cards with: product image, name, price per kg, circular + button
- Same bottom navigation with Catalogue active

SCREEN 3 - ORDER SUMMARY:
- Title "Récapitulatif"
- Product cards with quantity badges (2x, 1x style)
- Delivery info section with address and phone
- Subtotal and shipping summary
- "Envoyer commande" button
- Same navigation

SCREEN 4 - ADMIN PRE-ORDER:
- Title "Pré-commande"
- Client info with WhatsApp source indicator
- Editable product list with quantity inputs
- Margin calculation display in green
- Comments textarea
- Two buttons side by side: "Valider" (green) and "Refuser" (red)

Make it look premium, clean, and optimized for early morning use by busy restaurant owners.
```

---

## PROMPTS ALTERNATIFS PAR ÉCRAN

### Écran 1 - Accueil
```
Design a mobile home screen for SHOUK, a French market ordering app.
Header: Deep magenta gradient (#7B1041) with white "SHOUK" logo
Body: 
- "Produits du jour" section with scrollable vegetable cards
- Pink search bar with magnifier button
- Two pill buttons: "Commander comme hier" (magenta) and "Mes favoris" (rose)
Bottom: 4-tab navigation (Accueil active, Catalogue, Commandes, Factures)
Style: Rounded corners, soft pink (#FFE8EC) backgrounds, Poppins font
```

### Écran 2 - Catalogue
```
Design a product catalog screen for SHOUK market app.
Header: Magenta with SHOUK logo
Filters: Horizontal chips (Catégorie, Provenance, Conditionnement)
Product list: Cards with product emoji, name, price/kg, add button
Add button: Circular with + icon, pink border
Use soft pink cards on beige-pink background
French language UI
```

### Écran 3 - Panier/Récapitulatif
```
Design an order summary screen for SHOUK.
Show: 
- Product cards with quantity badges (2x, 1x format)
- Delivery info box with address
- Price breakdown (subtotal, shipping)
- "Envoyer commande" CTA button in magenta
Pink and magenta color scheme, rounded modern design
```

### Écran 4 - Admin Validation
```
Design an admin pre-order validation screen.
Show:
- Client name with WhatsApp indicator
- Editable product list with quantity inputs
- Margin calculation in green
- Comments text area
- Two action buttons: "Valider" (magenta) and "Refuser" (red)
Pink cards on beige background, professional but friendly design
```

---

## PROMPT POUR UPLOAD D'IMAGE

Si tu uploades les wireframes dans Stitch (mode Experimental):

```
Convert this wireframe into a polished mobile UI design.
Use this color scheme:
- Primary: #7B1041 (deep magenta)
- Accent: #D4688A (rose pink)
- Light: #FFE8EC (very light pink)
- Background: #FDF5F0 (beige-pink)

Keep the layout structure but make it modern and premium.
Add subtle shadows, rounded corners (15-25px), and use Poppins font.
This is for SHOUK, a French B2B food ordering app.
```

---

## PROMPT ÉCRANS SUPPLÉMENTAIRES

### Dashboard Admin
```
Design an admin dashboard for SHOUK market app.
Show KPI cards: 
- Revenue today (€)
- Margin % 
- Orders pending
- Unpaid invoices
Include a bar chart for top products by margin.
Alert section for low stock items.
Magenta/pink color scheme, clean data visualization.
```

### Livreur App
```
Design a delivery driver screen for SHOUK.
Show:
- Today's delivery route as numbered stops
- Current stop card with client name, address, order details
- "Livré" button with photo upload option
- Navigation to next stop
Simple, high-contrast design for outdoor use.
```

### Gestion Stock
```
Design an inventory management screen.
Product list with:
- Current stock quantity
- Min/max thresholds (color coded)
- Quick adjust buttons (+/-)
- Low stock warning badges in red
Include scan/search bar at top.
```

---

## CONSEILS D'UTILISATION STITCH

1. **Mode Standard** : Utilise les prompts texte ci-dessus
2. **Mode Experimental** : Upload les wireframes PNG avec le prompt d'image
3. **Itération** : Utilise le chat pour affiner ("Make the buttons rounder", "Change the header color to #7B1041")
4. **Export** : 
   - HTML/CSS pour dev rapide
   - Figma pour design polish
   - Tailwind CSS si tu veux React/Next.js

---

## EXPORT VERS FIGMA

Après génération dans Stitch:
1. Clique "Paste to Figma"
2. Dans Figma, crée un Design System avec les couleurs
3. Transforme en composants réutilisables
4. Ajoute les interactions/prototypage

---

**Bon dev à Mochet! 🍅🥕🍆**
