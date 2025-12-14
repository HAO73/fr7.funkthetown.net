# 🎨 Mise à jour layout "Qui nous sommes" - Photos côte à côte sur desktop

## 🎯 Modifications apportées :

### **Desktop (>1024px) :**
- ✅ Photos de Pat et Flo côte à côte
- ✅ Layout horizontal avec `flex-direction: row`
- ✅ Gap de 4rem entre les deux colonnes
- ✅ Chaque personne occupe 45% de la largeur
- ✅ Images plus grandes (80% width, 70vh height)

### **Tablette (769px-1024px) :**
- ✅ Photos côte à côte mais gap réduit (3rem)
- ✅ Largeur ajustée à 48% chacune
- ✅ Images légèrement plus petites (85% width, 65vh height)

### **Mobile (≤768px) :**
- ✅ Retour au layout vertical (colonne)
- ✅ Préservation de l'affichage mobile existant
- ✅ Images optimisées pour mobile

### **Petit mobile (≤480px) :**
- ✅ Layout ultra-optimisé
- ✅ Images et textes ajustés

## ⚡ Commandes de déploiement :

### 1. Sauvegarde sur le serveur
```bash
sudo cp /var/www/fr7.funkthetown.net/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/QuiNousSOmmes.html.backup.$(date +%Y%m%d_%H%M%S)
```

### 2. Copier le fichier mis à jour
```bash
# Depuis votre ordinateur, uploadez le fichier vers le serveur
# Puis sur le serveur :
sudo cp /path/to/uploaded/QuiNousSOmmes.html /var/www/fr7.funkthetown.net/
sudo chown www-data:www-data /var/www/fr7.funkthetown.net/QuiNousSOmmes.html
sudo chmod 644 /var/www/fr7.funkthetown.net/QuiNousSOmmes.html
```

### 3. Redémarrer Apache2
```bash
sudo systemctl reload apache2
```

### 4. Tests à effectuer
- **Desktop** : Vérifier que les deux photos sont côte à côte
- **Tablette** : Vérifier la transition progressive
- **Mobile** : Vérifier que l'affichage vertical fonctionne toujours
- **URL** : https://fr7.funkthetown.net/QuiNousSOmmes.html

## 📋 Validation finale :
- [ ] Desktop : Photos Pat et Flo côte à côte ✓
- [ ] Tablette : Layout intermédiaire fonctionnel ✓
- [ ] Mobile : Layout vertical préservé ✓
- [ ] Textes "Art Director" et "Creative Director" visibles sur tous formats ✓
- [ ] Navigation fluide entre les tailles d'écran ✓

## 🔧 Fichier modifié :
- ✅ `QuiNousSOmmes.html` - Layout responsive optimisé
