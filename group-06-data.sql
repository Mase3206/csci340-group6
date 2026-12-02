-- Run with psql after loading group-06-schema.sql.
-- Each run adds one new scenario. Scenario table scripts share a transaction;
-- pawn types are loaded separately so scenario failures cannot roll them back.

\set ON_ERROR_STOP on

\ir seed/pawn_types.sql

BEGIN;
\ir seed/factions.sql
\ir seed/faction_alliances.sql
\ir seed/faction_enemies.sql
\ir seed/faction_allowed_pawn_types.sql
\ir seed/save_games.sql
\ir seed/tiles.sql
\ir seed/buildings.sql
\ir seed/building_cells.sql
\ir seed/pawns.sql
\ir seed/items.sql
COMMIT;
