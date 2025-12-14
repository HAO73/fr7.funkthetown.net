#!/bin/bash

echo "🔍 Diagnostic complet pour fr7.funkthetown.net"
echo "=============================================="

DOMAIN="fr7.funkthetown.net"

echo "1️⃣ Vérification de la résolution DNS..."
echo "IP du domaine :"
dig +short $DOMAIN
echo "IP du serveur :"
curl -s ifconfig.me
echo ""

echo "2️⃣ Test de connectivité locale..."
curl -I https://$DOMAIN 2>/dev/null | head -5
echo ""

echo "3️⃣ Contenu servi (premières lignes)..."
curl -s https://$DOMAIN | head -10
echo ""

echo "4️⃣ Vérification des ports..."
echo "Port 80 :"
sudo netstat -tlnp | grep :80
echo "Port 443 :"
sudo netstat -tlnp | grep :443
echo "Port 8080 :"
sudo netstat -tlnp | grep :8080
echo ""

echo "5️⃣ Statut du firewall..."
sudo ufw status
echo ""

echo "6️⃣ Configuration Apache2..."
sudo apache2ctl -S | grep $DOMAIN
echo ""

echo "7️⃣ Fichiers dans le répertoire web..."
ls -la /var/www/$DOMAIN/ | head -10
echo ""

echo "8️⃣ Logs récents..."
echo "=== Access log ==="
sudo tail -5 /var/log/apache2/$DOMAIN.access.log 2>/dev/null || echo "Pas de logs d'accès"
echo "=== Error log ==="
sudo tail -5 /var/log/apache2/$DOMAIN.error.log 2>/dev/null || echo "Pas de logs d'erreur"
echo "=== Nginx access log ==="
sudo tail -5 /var/log/nginx/access.log | grep $DOMAIN || echo "Pas d'accès Nginx récent"

echo ""
echo "🎯 Pour tester depuis l'extérieur, utilisez :"
echo "   https://www.whatsmydns.net/#A/$DOMAIN"
echo "   https://downforeveryoneorjustme.com/$DOMAIN"
