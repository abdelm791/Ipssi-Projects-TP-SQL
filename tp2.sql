1. SELECT ville_nom 
  FROM villes_france_free  
  order By ville_population_2012 DESC LIMIT 10;

2. SELECT
    ville_nom,
    ville_surface
FROM
    villes_france_free
WHERE
    ville_surface IS NOT NULL
ORDER BY
    ville_surface ASC
LIMIT 50;

3. SELECT
    *
FROM
    departement
WHERE
    departement_code LIKE '97%';

4. SELECT
    v.ville_nom,
    d.departement_nom,
    v.ville_population_2012
FROM
    villes_france_free v
INNER JOIN departement d ON
    v.ville_departement = d.departement_code
ORDER BY
    v.ville_population_2012
DESC
LIMIT 10;

5. SELECT
    d.departement_nom,
    d.departement_code,
    COUNT(v.ville_id) AS nb_communes
FROM
    departement d
LEFT JOIN villes_france_free v ON
    d.departement_code = v.ville_departement
GROUP BY
    d.departement_code,
    d.departement_nom
ORDER BY nb_communes DESC;

6. SELECT 
    d.departement_nom,
    SUM(v.ville_surface) AS superficie_totale
FROM departement d
INNER JOIN villes_france_free v
    ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
ORDER BY superficie_totale DESC
LIMIT 10;

7. SELECT COUNT(*) AS nb_villes_saint
  FROM villes_france_free
  WHERE ville_nom LIKE 'Saint%';

8. SELECT 
    ville_nom,
    COUNT(*) AS occurrences
FROM villes_france_free
GROUP BY ville_nom
HAVING COUNT(*) > 1
ORDER BY occurrences DESC, ville_nom ASC;

9. SELECT ville_nom, ville_surface
FROM villes_france_free
WHERE ville_surface > (
    SELECT AVG(ville_surface)
    FROM villes_france_free
);

10. SELECT 
    d.departement_code,
    d.departement_nom,
    SUM(v.ville_population_2012) AS population_totale
FROM departement d
INNER JOIN villes_france_free v
    ON d.departement_code = v.ville_departement
GROUP BY d.departement_code, d.departement_nom
HAVING population_totale > 2000000
ORDER BY population_totale DESC;

11. UPDATE villes_france_free
SET ville_nom = REPLACE(ville_nom, '-', ' ')
WHERE ville_nom LIKE 'SAINT-%';
