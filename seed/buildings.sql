DO $$
DECLARE
    resource_blob jsonb := '[{"material": "brick", "rarity": 15}, {"description": "a thing in a game", "quantity": 1}]'::jsonb;
BEGIN
INSERT INTO buildings(name, health, damage, type, attributes, owned_by)
VALUES 
('wall', 100, 0, 'structure', resource_blob, 1),
('door', 25, 0, 'structure', resource_blob, 2),
('stove', 90, 15, 'utility', resource_blob, 1),
('bed', 50, 0, 'utility', resource_blob, 2),
('window', 15, 10, 'structure', resource_blob, 1);

END $$;

-- already ran, don't run again.
BEGIN;

UPDATE project_g06.buildings
SET attributes = '{"rarity": 15, "material": "brick", "quantity": 1, "description": "a thing in a game"}',
    owned_by   = 5
WHERE building_id = 2;

UPDATE project_g06.buildings
SET attributes = '{"rarity": 15, "material": "brick", "quantity": 1, "description": "a thing in a game"}'
WHERE building_id = 5;

UPDATE project_g06.buildings
SET attributes = '{"rarity": 15, "material": "brick", "quantity": 1, "description": "a thing in a game"}'
WHERE building_id = 1;

UPDATE project_g06.buildings
SET attributes = '{"rarity": 15, "material": "brick", "quantity": 1, "description": "a thing in a game"}',
    owned_by   = 5
WHERE building_id = 4;

UPDATE project_g06.buildings
SET attributes = '{"rarity": 15, "material": "brick", "quantity": 1, "description": "a thing in a game"}'
WHERE building_id = 3;

COMMIT;

-- CREATE TABLE IF NOT EXISTS buildings (
--     building_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

--     name varchar(40) NOT NULL,

--     -- keys: building material
--     -- values: required qty
--     -- If empty, the building has no cost.
--     items_required jsonb NOT NULL DEFAULT '{}'::jsonb,

--     -- time it takes to build, in seconds (pawns have work speed)
--     time_to_build int NOT NULL DEFAULT 0,

--     health int NOT NULL,
--     damage int NOT NULL,

--     -- used by the engine to determine what the building can do
--     -- ex: "bed" gives a pawn somewhere to sleep
--     type varchar(20) NOT NULL,

--     attributes jsonb NOT NULL DEFAULT '{}'::jsonb,

--     -- Relationships
--     owned_by bigint
--         REFERENCES factions(faction_id)
--         ON DELETE SET NULL
--         DEFAULT NULL
-- );
