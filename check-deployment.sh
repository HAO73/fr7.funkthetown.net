#!/bin/bash

# Script de vérification post-déploiement pour fr7.funkthetown.net

echo "🔍 Vérification du déploiement fr7.funkthetown.net"
echo "=============================================="

DOMAIN="fr7.funkthetown.net"
WEB_ROOT="/var/www/$DOMAIN"

# 1. Vérifier que le répertoire web existe
echo "📁 Vérification du répertoire web..."
if [ -d "$WEB_ROOT" ]; then
    echo "✅ Répertoire web existe: $WEB_ROOT"
    echo "   Fichiers présents:"
    ls -la $WEB_ROOT | head -10
else
    echo "❌ Répertoire web manquant: $WEB_ROOT"
fi

# 2. Vérifier la configuration Nginx
echo ""
echo "⚙️  Vérification de la configuration Nginx..."
sudo nginx -t
if [ $? -eq 0 ]; then
    echo "✅ Configuration Nginx valide"
else
    echo "❌ Erreur de configuration Nginx"
fi

# 3. Vérifier les certificats SSL
echo ""
echo "🔒 Vérification des certificats SSL..."
sudo certbot certificates | grep -A 5 $DOMAIN
if [ $? -eq 0 ]; then
    echo "✅ Certificats SSL trouvés"
else
    echo "❌ Aucun certificat SSL trouvé"
fi

# 4. Test d'accès HTTP et HTTPS
echo ""
echo "🌐 Test d'accès au site..."
echo "HTTP (devrait rediriger vers HTTPS):"
curl -I http://$DOMAIN 2>/dev/null | head -3

echo ""
echo "HTTPS:"
curl -I https://$DOMAIN 2>/dev/null | head -3

# 5. Vérifier les logs récents
echo ""
echo "📊 Logs récents (5 dernières lignes):"
echo "Access log:"
sudo tail -5 /var/log/nginx/$DOMAIN.access.log 2>/dev/null || echo "Pas de logs d'accès encore"

echo ""
echo "Error log:"
sudo tail -5 /var/log/nginx/$DOMAIN.error.log 2>/dev/null || echo "Pas d'erreurs récentes"

echo ""
echo "🎉 Vérification terminée !"
