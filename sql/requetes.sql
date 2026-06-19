

-- 1. Sélection de toutes les annonces disponibles
-- Utilité : Afficher uniquement les annonces qui ne sont pas encore vendues
SELECT * FROM annonces WHERE statut = 'disponible';

-- 2. Jointure pour afficher chaque annonce avec le nom du vendeur et la catégorie

SELECT a.titre, a.prix, a.etat, a.date_depot, 
       CONCAT(v.prenom, ' ', v.nom) AS vendeur, c.libelle AS categorie
FROM annonces a
INNER JOIN vendeurs v ON a.id_vendeur = v.id
INNER JOIN categories c ON a.id_categorie = c.id
ORDER BY a.date_depot DESC;

-- 3. Nombre d'annonces par catégorie et prix moyen
-- Utilité : Statistiques pour la page stats.html (tableau de bord)
SELECT c.libelle, COUNT(a.id) AS nb_annonces, AVG(a.prix) AS prix_moyen
FROM annonces a
RIGHT JOIN categories c ON a.id_categorie = c.id
GROUP BY c.id
ORDER BY nb_annonces DESC;

-- 4. Annonces dont le titre ou la description contient le mot "informatique"
-- Utilité : Fonction de recherche avancée par mot-clé
SELECT * FROM annonces 
WHERE titre LIKE '%informatique%' OR description LIKE '%informatique%';

-- 5. Les 5 annonces les plus chères
-- Utilité : Trouver rapidement le matériel haut de gamme
SELECT titre, prix, statut 
FROM annonces 
ORDER BY prix DESC 
LIMIT 5;