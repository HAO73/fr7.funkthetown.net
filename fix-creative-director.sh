#!/bin/bash

echo "🔧 Mise à jour du site fr7.funkthetown.net - Correction du texte 'Creative Director'"
echo "==============================================================================="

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

print_step "1️⃣ Sauvegarde des fichiers actuels..."
sudo cp $WEB_ROOT/QuiNousSOmmes.html $WEB_ROOT/QuiNousSOmmes.html.backup.$(date +%Y%m%d_%H%M%S)
sudo cp $WEB_ROOT/style.css $WEB_ROOT/style.css.backup.$(date +%Y%m%d_%H%M%S)
print_success "Sauvegarde créée"

print_step "2️⃣ Instructions pour la mise à jour..."
echo ""
print_warning "Vous devez copier les fichiers corrigés vers le serveur :"
echo ""
echo "# Copier les fichiers mis à jour"
echo "sudo cp /path/to/local/QuiNousSOmmes.html $WEB_ROOT/"
echo "sudo cp /path/to/local/style.css $WEB_ROOT/"
echo ""
echo "# Ajuster les permissions"
echo "sudo chown www-data:www-data $WEB_ROOT/QuiNousSOmmes.html"
echo "sudo chown www-data:www-data $WEB_ROOT/style.css"
echo "sudo chmod 644 $WEB_ROOT/QuiNousSOmmes.html"
echo "sudo chmod 644 $WEB_ROOT/style.css"
echo ""

print_step "3️⃣ Redémarrage d'Apache2..."
sudo systemctl reload apache2
print_success "Apache2 rechargé"

print_step "4️⃣ Test de la correction..."
echo ""
echo "🧪 Testez maintenant :"
echo "   • Desktop : https://fr7.funkthetown.net/QuiNousSOmmes.html"
echo "   • Mobile : Vérifiez aussi sur mobile"
echo ""
echo "🔍 Le texte 'Creative Director' devrait maintenant s'afficher correctement en desktop"

print_step "5️⃣ Vérification des logs..."
echo "Si problème, vérifiez les logs :"
echo "sudo tail -f /var/log/apache2/fr7.funkthetown.net.error.log"

print_success "Mise à jour terminée !"
