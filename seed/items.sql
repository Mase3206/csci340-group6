-- Add items to the DB
BEGIN;

-- These items live on the map.
INSERT INTO items (name, weight, value, attributes, held_by,
                   location_tile_id, location_cell_x, location_cell_y, contained_within)
VALUES
    ('gun', 3, 100, '{"strength": 20}',
     NULL, 1, 5, 6, NULL),
    ('steel bar', 7, 10, '{"qty": 8}',
     NULL, 2, 18, 3, NULL),
    ('oak log', 4, 2, '{"qty": 387}',
     NULL, 1, 8, 14, NULL),
    ('rock', 40000, 100000, '{"qty": 1}',
     NULL, 2, 3, 5, NULL)

RETURNING item_id, name, location_tile_id, location_cell_x, location_cell_y;


-- These items are held by a pawn.
INSERT INTO items (name, weight, value, attributes, held_by,
                   location_tile_id, location_cell_x, location_cell_y, contained_within)
VALUES
    ('gun', 3, 100, '{"strength": 20}',
     1, NULL, NULL, NULL, NULL),
    ('eviscerator', 15, 2300, '{"strength": 190000000}',
     2, NULL, NULL, NULL, NULL),
    ('steam', 1, 5, '{"qty": 1800}',
     4, NULL, NULL, NULL, NULL)

RETURNING item_id, name, held_by;


-- These items are located within a building.
INSERT INTO items (name, weight, value, attributes, held_by,
                   location_tile_id, location_cell_x, location_cell_y, contained_within)
VALUES
    ('money', 0, 1, '{"qty": 1000}',
     NULL, NULL, NULL, NULL, 1),
    ('food', 2, 19, '{"qty": 7, "nutrition": 8}',
     NULL, NULL, NULL, NULL, 3),
    ('taser', 2, 40, '{"strength": 12}',
     NULL, NULL, NULL, NULL, 2)

RETURNING item_id, name, contained_within;


COMMIT;