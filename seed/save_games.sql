-- Create save games
BEGIN;

INSERT INTO save_games (save_progress)
VALUES
    (94.6),
    (18.0),
    (NULL),
    (4.0),
    (38.2)
RETURNING save_id, save_progress;

COMMIT;