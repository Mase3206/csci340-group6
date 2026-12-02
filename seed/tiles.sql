-- Add tiles to the DB
BEGIN;

INSERT INTO tiles (save_id, q, r, s, biome,
                   temp_min, temp_max, owned_by)
VALUES
    (1, 1, 1, 1, 'desert',
     20, 50, 5),
    (1, 1, 1, 2, 'tundra',
     -10, 10, 1),
    (1, 1, 2, 2, 'lake',
     8, 31, 1),
    (2, 3, 1, 4, 'tropical',
     10, 30, 5),
    (3, 4, 5, 3, 'lake',
     8, 31, 5);

COMMIT;
