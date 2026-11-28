DO $$
DECLARE
    resource_blob jsonb := '[{"item": "steel", "quantity": 55}, {"item": "wood", "quantity": 30}]'::jsonb;
BEGIN
    INSERT INTO pawn_types (class_name, subclass_name, body_mass, resource_amounts, speed, base_damage, armor)
    VALUES
        ('Human', 'Baseliner', 60, resource_blob, 4, 2, 0),
        ('Human', 'Dirtmole', 60, resource_blob, 4, 2, 0),
        ('Human', 'Genie', 60, resource_blob, 4, 2, 0),

        ('Mechanoid', 'Cleansweeper', 42, resource_blob, 5, 3, 2),
        ('Mechanoid', 'Militor', 60, resource_blob, 5, 3, 2),
        ('Mechanoid', 'Scyther', 180, resource_blob, 5, 3, 2),

        ('Animal', 'Cow', 110, resource_blob, 1, 0, 0),
        ('Animal', 'Sheep', 55, resource_blob, 1, 0, 0),
        ('Animal', 'Bear', 150, resource_blob, 1, 2, 1),

        ('Insectoid', 'Megascarab', 200, resource_blob, 4, 3, 1),
        ('Insectoid', 'Spelopede', 180, resource_blob, 4, 3, 1),
        ('Insectoid', 'Megaspider', 80, resource_blob, 4, 3, 1);
END $$;

/*

    type_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    class_name varchar(20) NOT NULL,
    subclass_name varchar(20) NOT NULL,
    body_mass int,
    resource_amounts jsonb NOT NULL DEFAULT '{}'::jsonb,
    speed int,
    base_damage int,
    armor int
*/