-- Returns the first value of the input enum type.
-- `enum_first(null::rainbow) → red`
CREATE FUNCTION enum_first( anyenum ) RETURNS anyenum;

-- Returns the last value of the input enum type.
-- `enum_last(null::rainbow) → purple`
CREATE FUNCTION enum_last( anyenum ) RETURNS anyenum;

-- Returns all values of the input enum type in an ordered array.
-- `enum_range(null::rainbow) → {red,orange,yellow,​green,blue,purple}`
CREATE FUNCTION enum_range( anyenum ) RETURNS anyarray;

-- Returns the range between the two given enum values, as an ordered array. The values must be from the same enum type. If the first parameter is null, the result will start with the first value of the enum type. If the second parameter is null, the result will end with the last value of the enum type.
-- `enum_range('orange'::rainbow, 'green'::rainbow) → {orange,yellow,green}`
CREATE FUNCTION enum_range( anyenum, anyenum ) RETURNS anyarray;
