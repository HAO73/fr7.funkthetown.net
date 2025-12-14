# 📱 Correction positionnement boutons Home sur mobile

## 🎯 Problème résolu :
Sur mobile, les boutons Home étaient en position fixe et pouvaient être cachés ou mal positionnés. Maintenant ils sont placés sous le contenu verticalement.

## ✅ Pages modifiées :

### 1. **QuiNousSOmmes.html**
- ✅ Desktop : Photos côte à côte, bouton fixe
- ✅ Mobile : Photos en colonne, bouton sous le contenu
- ✅ Scroll autorisé sur mobile

### 2. **Cequenousfaisons.html** 
- ✅ Desktop : Grille 2x2, bouton fixe
- ✅ Mobile : Grille 1 colonne, bouton sous la grille
- ✅ Scroll autorisé

### 3. **Ouallonsnous.html**
- ✅ Desktop : Image plein écran avec texte, bouton fixe
- ✅ Mobile : Layout adaptatif, bouton sous le contenu
- ✅ Scroll autorisé

### 4. **CommentNouslefaisons.html**
- ✅ Desktop : Texte centré, bouton fixe
- ✅ Mobile : Layout vertical, bouton sous le texte
- ✅ Scroll autorisé

## 📱 Nouveau comportement mobile :

### Avant (Problématique) :
```
┌─────────────────┐
│     Contenu     │
│                 │
│                 │ <- Contenu peut être coupé
│                 │
│           [Home]│ <- Bouton fixe, peut cacher du contenu
└─────────────────┘
```

### Après (Corrigé) :
```
┌─────────────────┐
│     Contenu     │
│                 │
│                 │
│                 │
│                 │
│     [Home]      │ <- Bouton centré sous le contenu
└─────────────────┘
```

## ⚡ Commandes de déploiement :

### 1. Sauvegarde sur le serveur
```bash
# Sauvegarder les anciennes versions
sudo cp /var/www/fr7.funkthetown.net/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/backup/
sudo cp /var/www/fr7.funkthetown.net/Cequenousfaisons.html /var/www/fr7.funkthetown.net/backup/
sudo cp /var/www/fr7.funkthetown.net/Ouallonsnous.html /var/www/fr7.funkthetown.net/backup/
sudo cp /var/www/fr7.funkthetown.net/CommentNouslefaisons.html /var/www/fr7.funkthetown.net/backup/
```

### 2. Copier les fichiers mis à jour
```bash
# Depuis votre ordinateur, uploadez tous les fichiers modifiés vers le serveur
# Puis sur le serveur :
sudo cp /path/to/uploaded/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/
sudo cp /path/to/uploaded/Cequenousfaisons.html /var/www/fr7.funkthetown.net/
sudo cp /path/to/uploaded/Ouallonsnous.html /var/www/fr7.funkthetown.net/
sudo cp /path/to/uploaded/CommentNouslefaisons.html /var/www/fr7.funkthetown.net/

# Ajuster les permissions
sudo chown www-data:www-data /var/www/fr7.funkthetown.net/*.html
sudo chmod 644 /var/www/fr7.funkthetown.net/*.html
```

### 3. Redémarrer Apache2
```bash
sudo systemctl reload apache2
```

### 4. Tests à effectuer
**URLs à tester sur mobile :**
- https://fr7.funkthetown.net/QuiNousSOmmes.html
- https://fr7.funkthetown.net/Cequenousfaisons.html  
- https://fr7.funkthetown.net/Ouallonsnous.html
- https://fr7.funkthetown.net/CommentNouslefaisons.html

**Validation mobile :**
- [ ] Bouton Home visible et accessible ✓
- [ ] Bouton Home sous le contenu ✓
- [ ] Scroll fonctionne correctement ✓
- [ ] Layout responsive préservé ✓

**Validation desktop :**
- [ ] Bouton Home en position fixe (flottant) ✓
- [ ] Layout desktop inchangé ✓
- [ ] Toutes les fonctionnalités préservées ✓
