-- ============================================================
-- ISI-Market : Données de test
-- Fichier : sql/seed.sql
-- ============================================================

-- Insérer des vendeurs
INSERT INTO vendeurs (nom, prenom, contact, date_inscription) VALUES
('Diop', 'Aminata', 'aminata.diop@isi.sn', '2025-09-01'),
('Fall', 'Mamadou', 'mamadou.fall@isi.sn', '2025-09-02'),
('Ndiaye', 'Fatou', 'fatou.ndiaye@isi.sn', '2025-09-03'),
('Sow', 'Ibrahima', 'ibrahima.sow@isi.sn', '2025-09-04'),
('Ba', 'Mariama', 'mariama.ba@isi.sn', '2025-09-05');

-- Insérer des catégories
INSERT INTO categories (libelle, description) VALUES
('Livres', 'Manuels, supports de cours, romans'),
('Matériel', 'Ordinateurs, périphériques, accessoires'),
('Services', 'Cours particuliers, aide aux devoirs, réparations'),
('Autres', 'Divers (vêtements, mobiliers, etc.)');

-- Insérer des annonces (≥ 15)
INSERT INTO annonces (titre, description, prix, etat, date_depot, statut, id_vendeur, id_categorie) VALUES

-- Livres (catégorie 1)
('Algorithmique et programmation', 'Livre de référence pour L1, excellent état', 5000, 'Bon état', '2026-01-10', 'disponible', 1, 1),
('Mathématiques supérieures', 'Tome 1 et 2, très peu utilisés', 7500, 'Neuf', '2026-01-12', 'disponible', 2, 1),
('Réseaux informatiques', 'Cours complet avec exercices', 3000, 'Usagé', '2026-01-15', 'vendu', 3, 1),
('Base de données SQL', 'Support de cours du semestre', 4000, 'Bon état', '2026-01-18', 'disponible', 1, 1),
('Anglais technique', 'Livre + CD audio', 2500, 'Usagé', '2026-01-20', 'disponible', 4, 1),

-- Matériel (catégorie 2)
('PC portable Dell Inspiron', 'i5, 8Go RAM, 256Go SSD, écran 15''', 350000, 'Bon état', '2026-01-11', 'disponible', 2, 2),
('Souris sans fil Logitech', 'Neuve, avec récepteur USB', 10000, 'Neuf', '2026-01-13', 'disponible', 3, 2),
('Casque audio JBL', 'Réduction de bruit, excellent son', 45000, 'Bon état', '2026-01-16', 'vendu', 5, 2),
('Clavier mécanique', 'Rétroéclairé, switches bleus', 25000, 'Neuf', '2026-01-19', 'disponible', 1, 2),
('Disque dur externe 1To', 'USB 3.0, stockage sécurisé', 60000, 'Bon état', '2026-01-22', 'disponible', 2, 2),

-- Services (catégorie 3)
('Cours particuliers en maths', 'Étudiant en L2 donne cours niveau L1', 10000, 'Neuf', '2026-01-14', 'disponible', 4, 3),
('Aide à la rédaction de rapports', 'Correction orthographe et mise en page', 5000, 'Neuf', '2026-01-17', 'disponible', 5, 3),
('Réparation de téléphone', 'Changement d''écran, batterie, etc.', 15000, 'Neuf', '2026-01-21', 'disponible', 3, 3),

-- Autres (catégorie 4)
('Table et chaise de bureau', 'Bureau étudiant, bon état', 30000, 'Usagé', '2026-01-23', 'disponible', 1, 4),
('Lampe de bureau LED', 'Avec variateur d'intensité', 12000, 'Neuf', '2026-01-25', 'disponible', 2, 4);