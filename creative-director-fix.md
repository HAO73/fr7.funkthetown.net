# 🔧 Correction du problème "Creative Director" - fr7.funkthetown.net

## 🎯 Problème résolu :
Le texte "Creative Director" ne s'affichait plus en version desktop à cause d'un conflit CSS entre :
- `style.css` : `.Def_Asso{flex-direction:row}` (supprimé)
- `QuiNousSOmmes.html` : `.Def_Asso{flex-direction:column}` (préservé)

## ⚡ Commandes pour déployer la correction sur le serveur :

### 1. Se connecter au serveur et faire une sauvegarde
```bash
sudo cp /var/www/fr7.funkthetown.net/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/QuiNousSOmmes.html.backup
sudo cp /var/www/fr7.funkthetown.net/style.css /var/www/fr7.funkthetown.net/style.css.backup
```

### 2. Copier les fichiers corrigés (depuis votre ordinateur local)
```bash
# Upload les fichiers corrigés vers le serveur
# Puis sur le serveur :
sudo cp /path/to/uploaded/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/
sudo cp /path/to/uploaded/style.css /var/www/fr7.funkthetown.net/

# Ajuster les permissions
sudo chown www-data:www-data /var/www/fr7.funkthetown.net/QuiNousSOmmes.html
sudo chown www-data:www-data /var/www/fr7.funkthetown.net/style.css
sudo chmod 644 /var/www/fr7.funkthetown.net/QuiNousSOmmes.html
sudo chmod 644 /var/www/fr7.funkthetown.net/style.css
```

### 3. Redémarrer Apache2
```bash
sudo systemctl reload apache2
```

### 4. Tester la correction
```bash
# Test local
curl -s https://fr7.funkthetown.net/QuiNousSOmmes.html | grep -i "creative director"

# Test dans le navigateur
# https://fr7.funkthetown.net/QuiNousSOmmes.html
```

## ✅ Validation :
- [ ] Texte "Art Director" (Pat) visible
- [ ] Texte "Creative Director" (Flo) visible  
- [ ] Affichage correct en desktop
- [ ] Affichage correct en mobile
- [ ] Aucun conflit CSS

## 📁 Fichiers modifiés :
- ✅ `QuiNousSOmmes.html` - Styles inline nettoyés
- ✅ `style.css` - Règle conflictuelle supprimée
