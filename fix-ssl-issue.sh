#!/bin/bash

echo "🔧 Script de résolution du problème SSL pour fr7.funkthetown.net"
echo "================================================================"

DOMAIN="fr7.funkthetown.net"
CONF_NAME="fr7.funkthetown.net.funkthetown.net.conf"

# Étape 1: Backup de la configuration actuelle
echo "1️⃣ Sauvegarde de la configuration actuelle..."
sudo cp /etc/nginx/sites-enabled/$CONF_NAME /etc/nginx/sites-enabled/$CONF_NAME.backup 2>/dev/null || echo "Pas de config à sauvegarder"

# Étape 2: Désactiver temporairement le site SSL
echo "2️⃣ Désactivation temporaire du site SSL..."
sudo rm -f /etc/nginx/sites-enabled/$CONF_NAME

# Étape 3: Créer le répertoire web
echo "3️⃣ Création du répertoire web..."
sudo mkdir -p /var/www/$DOMAIN
sudo chown -R www-data:www-data /var/www/$DOMAIN

# Étape 4: Configuration temporaire HTTP
echo "4️⃣ Configuration temporaire HTTP seulement..."
sudo tee /etc/nginx/sites-available/$DOMAIN-temp > /dev/null <<EOF
server {
    listen 80;
    server_name $DOMAIN www.$DOMAIN;
    root /var/www/$DOMAIN;
    index index.html;
    
    location /.well-known/acme-challenge/ {
        root /var/www/$DOMAIN;
        allow all;
    }
    
    location / {
        try_files \$uri \$uri/ =404;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/$DOMAIN-temp /etc/nginx/sites-enabled/

# Étape 5: Tester et redémarrer nginx
echo "5️⃣ Test de la configuration temporaire..."
sudo nginx -t
if [ $? -eq 0 ]; then
    sudo systemctl reload nginx
    echo "✅ Configuration temporaire OK"
else
    echo "❌ Erreur de configuration"
    exit 1
fi

# Étape 6: Générer les certificats
echo "6️⃣ Génération des certificats SSL..."
sudo certbot certonly --webroot -w /var/www/$DOMAIN -d $DOMAIN -d www.$DOMAIN

if [ $? -eq 0 ]; then
    echo "✅ Certificats générés avec succès"
    
    # Étape 7: Restaurer la configuration SSL
    echo "7️⃣ Restoration de la configuration SSL..."
    sudo rm -f /etc/nginx/sites-enabled/$DOMAIN-temp
    
    if [ -f "/etc/nginx/sites-enabled/$CONF_NAME.backup" ]; then
        sudo mv /etc/nginx/sites-enabled/$CONF_NAME.backup /etc/nginx/sites-enabled/$CONF_NAME
    fi
    
    # Test final
    echo "8️⃣ Test final..."
    sudo nginx -t
    if [ $? -eq 0 ]; then
        sudo systemctl reload nginx
        echo "🎉 Déploiement SSL terminé avec succès !"
        echo "👉 Testez: https://$DOMAIN"
    else
        echo "❌ Erreur dans la configuration finale"
    fi
else
    echo "❌ Erreur lors de la génération des certificats"
fi
