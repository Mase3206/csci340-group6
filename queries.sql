-- QUERY 1
-- Get the cells with pawns, and return their location, ID, hunger (higher is better), and faction name.

SELECT cells.tile_id, cells.cell_x, cells.cell_y,
       pawns.pawn_id, pawns.hunger, factions.faction_name FROM pawns
JOIN factions ON (pawns.member_of = factions.faction_id)
JOIN cells ON (pawns.pawn_id = ANY (cells.pawn_ids));


-- QUERY 2
-- For each faction, get its member pawn IDs, the names of its allies, and the names of its enemies.

WITH cte_alliances AS (
    SELECT left_ally, right_ally
    FROM faction_alliances

    UNION ALL

    SELECT right_ally, left_ally
    FROM faction_alliances
),
cte_enemies AS (
    SELECT left_enemy, right_enemy
    FROM faction_enemies

    UNION ALL

    SELECT right_enemy, left_enemy
    FROM faction_enemies
),
cte_factions_with_pawns AS (
    SELECT DISTINCT faction_id, faction_name FROM factions
    JOIN pawns ON factions.faction_id = pawns.member_of
)
SELECT
    cte_factions_with_pawns.faction_name,
    COALESCE(
        ARRAY_AGG(DISTINCT pawns.pawn_id)
        FILTER (WHERE pawns.member_of = cte_alliances.left_ally),
        ARRAY[]::bigint[]
    ) AS members,
    COALESCE(
        ARRAY_AGG(DISTINCT factions.faction_name)
        FILTER (WHERE cte_alliances.left_ally = pawns.member_of
            AND cte_alliances.right_ally = factions.faction_id),
        ARRAY[]::varchar[]
    ) AS allied_factions,
    COALESCE(
        ARRAY_AGG(DISTINCT factions.faction_name)
        FILTER (WHERE cte_enemies.left_enemy = pawns.member_of
            AND cte_enemies.right_enemy = factions.faction_id),
        ARRAY[]::varchar[]
    ) AS enemy_factions
FROM pawns, cte_enemies, cte_alliances, factions, cte_factions_with_pawns
WHERE pawns.member_of = cte_factions_with_pawns.faction_id
GROUP BY cte_factions_with_pawns.faction_name;


-- QUERY 3
-- Get the number of pawns, buildings, and items on each tile.

SELECT
    DISTINCT tile_id,
    SUM(pawn_count) OVER ( PARTITION BY tile_id ) as pawn_ct,
    SUM(building_count) OVER ( PARTITION BY tile_id ) as building_ct,
    SUM(item_count) OVER ( PARTITION BY tile_id ) as item_ct
FROM cells
ORDER BY tile_id;


-- QUERY 4
-- Get all items (weapons, to be specific) held by a player whose strength is greater than 15.

SELECT
    item_id, name, value,
    (attributes->'strength')::NUMERIC as strength,
    held_by
FROM items
WHERE (attributes->'strength')::NUMERIC > 15
  AND held_by is not NULL;
