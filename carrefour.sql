-- 5.1.2 Table "articles" (équivalent de la manipulation SQLiteStudio)
-- NB : dans le sujet, "CONSTRAINT article UNIQUE" n'a pas de colonne, ce que SQLite refuse.
--      La contrainte d'unicité porte ici sur le code-barres.
CREATE TABLE articles (
    id          INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    designation TEXT (128) NOT NULL,
    prix        REAL NOT NULL,
    codeBarre   TEXT (13) NOT NULL,
    quantite    INTEGER DEFAULT (0),
    CONSTRAINT article UNIQUE (codeBarre)
);

-- 5.1.3 Les articles (identiques à l'onglet Données de SQLiteStudio)
INSERT INTO articles (id, designation, prix, codeBarre, quantite) VALUES
    (1, 'Petits pois (boîte de 500 gr)',                  2.45, '5231478036429', 125),
    (2, 'Pâtes Panzani (paquet de 250gr)',                1.75, '7322460072520',  80),
    (3, 'Eau minéral Volvic (pack de 6 bouteilles 1.5l)', 4.85, '9780201379624',  62),
    (4, 'Plaque chocolat noir Lindt (125g, 75%)',         3.55, '3541069873046',  50);
