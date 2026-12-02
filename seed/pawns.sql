BEGIN;
INSERT INTO pawns(member_of, pawn_type, location_tile_id, location_cell_x, location_cell_y, hunger, sleep, mood, work_speed)
VALUES
(1, 1, 1, 25, 50, 10, 80, 8, 0.75),
(1, 2, 1, 25, 45, 5, 75, 12, 0.75),
(1, 3, 1, 30, 35, 8, 76, 6, 0.50),

(5, 1 , 2, 25, 30, 100, 100, 100, 2.5),
(5, 2 , 2, 30, 35, 100, 100, 100, 2.5);

