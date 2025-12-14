#!/bin/bash

echo "📱 Déploiement de la correction des boutons Home sur mobile"
echo "========================================================="

DOMAIN="fr7.funkthetown.net"
WEB_ROOT="/var/www/$DOMAIN"

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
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

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Vérifier que le répertoire existe
if [ ! -d "$WEB_ROOT" ]; then
    print_error "Le répertoire $WEB_ROOT n'existe pas"
    exit 1
fi

print_step "1️⃣ Création du répertoire de sauvegarde..."
sudo mkdir -p $WEB_ROOT/backup
timestamp=$(date +%Y%m%d_%H%M%S)

print_step "2️⃣ Sauvegarde des fichiers actuels..."
pages=("QuiNousSOmmes.html" "Cequenousfaisons.html" "Ouallonsnous.html" "CommentNouslefaisons.html")

for page in "${pages[@]}"; do
    if [ -f "$WEB_ROOT/$page" ]; then
        sudo cp "$WEB_ROOT/$page" "$WEB_ROOT/backup/${page%.html}_$timestamp.html"
        print_success "Sauvegardé : $page"
    else
        print_warning "Fichier non trouvé : $page"
    fi
done

print_step "3️⃣ Instructions pour copier les nouveaux fichiers..."
echo ""
print_warning "Vous devez maintenant :"
echo "   1. Copier les 4 fichiers HTML mis à jour vers le serveur"
echo "   2. Les placer dans $WEB_ROOT/"
echo "   3. Ajuster les permissions"
echo ""
echo "Commandes à exécuter après l'upload :"
echo ""
echo "# Copier les fichiers"
for page in "${pages[@]}"; do
    echo "sudo cp /path/to/uploaded/$page $WEB_ROOT/"
done
echo ""
echo "# Ajuster les permissions"
echo "sudo chown www-data:www-data $WEB_ROOT/*.html"
echo "sudo chmod 644 $WEB_ROOT/*.html"
echo ""

print_step "4️⃣ Redémarrage d'Apache2..."
sudo systemctl reload apache2
if [ $? -eq 0 ]; then
    print_success "Apache2 rechargé avec succès"
else
    print_error "Erreur lors du rechargement d'Apache2"
fi

print_step "5️⃣ Tests recommandés..."
echo ""
echo "📱 Testez sur mobile :"
echo "   • https://fr7.funkthetown.net/QuiNousSOmmes.html"
echo "   • https://fr7.funkthetown.net/Cequenousfaisons.html"  
echo "   • https://fr7.funkthetown.net/Ouallonsnous.html"
echo "   • https://fr7.funkthetown.net/CommentNouslefaisons.html"
echo ""
echo "✅ Le bouton Home devrait maintenant être :"
echo "   📱 Mobile : Sous le contenu (centré)"
echo "   🖥️  Desktop : En position fixe (flottant)"

print_step "6️⃣ Vérification des logs..."
echo "Si problème, vérifiez :"
echo "sudo tail -f /var/log/apache2/fr7.funkthetown.net.error.log"

print_success "Déploiement préparé ! N'oubliez pas de copier les fichiers mis à jour."
