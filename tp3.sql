1. SELECT *
FROM client
WHERE prenom = 'Muriel'
  AND password = SHA1('test11');

2.  SELECT nom, COUNT(commande_id) AS nb_commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(commande_id) > 1

3. SELECT 
    nom,
    COUNT(DISTINCT commande_id) AS nb_commandes,
    GROUP_CONCAT(DISTINCT commande_id ORDER BY commande_id SEPARATOR ', ') AS liste_commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1;

4. UPDATE commande_ligne
SET prix_total = prix_unitaire * quantite;

5. SELECT 
    c.id AS commande_id,
    c.date_achat,
    cl.prenom,
    cl.nom,
    SUM(clg.prix_total) AS montant_total
FROM commande c
INNER JOIN client cl 
    ON c.client_id = cl.id
INNER JOIN commande_ligne clg 
    ON c.id = clg.commande_id
GROUP BY c.id, c.date_achat, cl.prenom, cl.nom
ORDER BY c.id ASC;

6. UPDATE commande c 
  SET cache_prix_total=(
     Select sum(prix_total) from commande_ligne cl 
     where c.id = cl.commande_id);

7. SELECT 
    YEAR(date_achat) AS annee,
    MONTH(date_achat) AS mois,
    SUM(cache_prix_total) AS montant_mensuel
FROM commande
GROUP BY YEAR(date_achat), MONTH(date_achat)
ORDER BY annee ASC, mois ASC;

8. SELECT 
    cl.id,
    cl.prenom,
    cl.nom,
    SUM(c.cache_prix_total) AS montant_total_client
FROM client cl
INNER JOIN commande c 
    ON cl.id = c.client_id
GROUP BY cl.id, cl.prenom, cl.nom
ORDER BY montant_total_client DESC
LIMIT 10;

9. SELECT 
    date_achat,
    SUM(cache_prix_total) AS montant_journalier
FROM commande
GROUP BY date_achat

10. ALTER TABLE commande
ADD COLUMN category INT;

11. UPDATE commande
SET category = CASE
    WHEN cache_prix_total < 200 THEN 1
    WHEN cache_prix_total >= 200 AND cache_prix_total < 500 THEN 2
    WHEN cache_prix_total >= 500 AND cache_prix_total <= 1000 THEN 3
    WHEN cache_prix_total > 1000 THEN 4
END;

12. CREATE TABLE commande_category (
    id INT  AUTO_INCREMENT PRIMARY KEY,
    descriptif VARCHAR(255) NOT NULL
);

13. INSERT INTO commande_category (id, descriptif) VALUES
(1, 'Commandes de moins de 200€'),
(2, 'Commandes entre 200€ et 500€'),
(3, 'Commandes entre 500€ et 1 000€'),
(4, 'Commandes supérieures à 1 000€');

14.  
-- Requête 1 : supprimer les lignes des commandes concernées
DELETE commande_ligne
FROM commande_ligne
INNER JOIN commande ON commande_ligne.commande_id = commande.id
WHERE commande.date_achat < '2019-02-01';

-- Requête 2 : supprimer les commandes concernées
DELETE FROM commande
WHERE date_achat < '2019-02-01';