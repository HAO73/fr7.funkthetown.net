#!/bin/bash

echo "🎨 Déploiement du nouveau layout desktop pour fr7.funkthetown.net"
echo "================================================================="

DOMAIN="fr7.funkthetown.net"
WEB_ROOT="/var/www/$DOMAIN"

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_step() {
    echo -e "${BLUE}$1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Vérification que le répertoire existe
if [ ! -d "$WEB_ROOT" ]; then
    echo "❌ Erreur : Le répertoire $WEB_ROOT n'existe pas"
    exit 1
fi

print_step "1️⃣ Sauvegarde de l'ancien fichier..."
sudo cp $WEB_ROOT/QuiNousSOmmes.html $WEB_ROOT/QuiNousSOmmes.html.backup.$(date +%Y%m%d_%H%M%S)
print_success "Sauvegarde créée"

print_step "2️⃣ Instructions de déploiement..."
echo ""
print_warning "Vous devez maintenant :"
echo "   1. Copier le fichier QuiNousSOmmes.html mis à jour vers le serveur"
echo "   2. Remplacer l'ancien fichier : sudo cp QuiNousSOmmes.html $WEB_ROOT/"
echo "   3. Ajuster les permissions : sudo chown www-data:www-data $WEB_ROOT/QuiNousSOmmes.html"
echo "   4. Redémarrer Apache2 : sudo systemctl reload apache2"
echo ""

print_step "3️⃣ Aperçu des changements..."
echo ""
echo "🖥️  DESKTOP (>1024px) :"
echo "   ┌─────────────────────────────────────────────────────────┐"
echo "   │                                                         │"
echo "   │    ┌─────────────┐              ┌─────────────┐        │"
echo "   │    │             │              │             │        │"
echo "   │    │   Pat.jpg   │    4rem      │   Flo.jpg   │        │"
echo "   │    │             │     gap      │             │        │"
echo "   │    └─────────────┘              └─────────────┘        │"
echo "   │    Art Director                  Creative Director      │"
echo "   │                                                         │"
echo "   └─────────────────────────────────────────────────────────┘"
echo ""
echo "📱 MOBILE (≤768px) :"
echo "   ┌─────────────────┐"
echo "   │   ┌─────────┐   │"
echo "   │   │ Pat.jpg │   │"
echo "   │   └─────────┘   │"
echo "   │  Art Director   │"
echo "   │                 │"
echo "   │   ┌─────────┐   │"
echo "   │   │ Flo.jpg │   │"  
echo "   │   └─────────┘   │"
echo "   │Creative Director│"
echo "   └─────────────────┘"

print_step "4️⃣ Test après déploiement..."
echo ""
echo "🧪 URLs à tester :"
echo "   • Desktop : https://fr7.funkthetown.net/QuiNousSOmmes.html"
echo "   • Mobile : Même URL sur mobile"
echo ""
echo "✅ Résultat attendu :"
echo "   • Desktop : Pat et Flo côte à côte"
echo "   • Mobile : Pat au-dessus, Flo en-dessous"

print_success "Guide de déploiement prêt !"
