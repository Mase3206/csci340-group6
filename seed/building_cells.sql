BEGIN;
INSERT INTO building_cells(location_tile_id, location_cell_x, location_cell_y, building_id)
VALUES
(1, 25, 25, 1),
(2, 0, 12, 2),
(1, 5, 10, 3),
(2, 10, 10, 4),
(1,25, 12, 5);
ROLLBACK;



-- CREATE TABLE IF NOT EXISTS building_cells (
--     location_tile_id bigint
--         REFERENCES tiles(tile_id)
--         ON DELETE RESTRICT,
--     location_cell_x int,
--     location_cell_y int,
--     building_id bigint
--         REFERENCES buildings(building_id)
--         ON DELETE RESTRICT,
--     PRIMARY KEY (location_tile_id, location_cell_x, location_cell_y, building_id)
-- );
