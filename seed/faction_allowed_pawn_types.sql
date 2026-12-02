/*
CREATE TABLE IF NOT EXISTS faction_allowed_pawn_types (
    faction_id bigint NOT NULL,
    pawn_type_id bigint NOT NULL,
    PRIMARY KEY (faction_id, pawn_type_id)
);
*/
ROLLBACK;
BEGIN;
-- ABORT;
-- ROLLBACK;
INSERT INTO faction_allowed_pawn_types (faction_id, pawn_type_id)
VALUES 
    (1,1),
    (1,2),
    (1,3),
    (1,7),
    (1,8),
    (1,9),
    (2, 1), 
    (2, 2), 
    (2, 3), 
    (2, 4), 
    (2, 5), 
    (2, 6), 
    (2, 7), 
    (2, 8),
    (2, 9), 
    (2, 10), 
    (2, 11), 
    (2, 12),
    (3, 1), 
    (3, 2),
    (3, 3),
    (3, 7),
    (3, 8),
    (3, 9),
    (4, 1), 
    (4, 2),
    (4, 3),
    (4, 7),
    (4, 8),
    (4, 9),
    (5, 1), 
    (5, 2),
    (5, 3),
    (5, 7),
    (5, 8),
    (5, 9),
    (6, 1), 
    (6, 2),
    (6, 3),
    (6, 7),
    (6, 8),
    (6, 9),
    (7, 1), 
    (7, 2),
    (7, 3),
    (7, 7),
    (7, 8),
    (7, 9),
    (8, 1), 
    (8, 2),
    (8, 3),
    (8, 7),
    (8, 8),
    (8, 9),
    (9, 1), 
    (9, 2),
    (9, 3),
    (9, 7),
    (9, 8),
    (9, 9),
    (10, 1), 
    (10, 2),
    (10, 3),
    (10, 7),
    (10, 8),
    (10, 9),
    (11, 4), 
    (11, 5),
    (11, 6),
    (12, 10), 
    (12, 11),
    (12, 12);

-- RETURNING faction_id, pawn_type;

ROLLBACK;


BEGIN;
INSERT INTO faction_allowed_pawn_types (faction_id, pawn_type_id)
VALUES 
    (1, 3),
    (1, 7),
    (1, 8),
    (1, 9)
    ;
ROLLBACK;
SELECT * FROM faction_allowed_pawn_types;