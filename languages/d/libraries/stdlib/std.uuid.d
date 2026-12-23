import std.uuid;
/// Generate a random version 4 UUID. Use its string conversion for the canonical representation.
UUID randomUUID(RNG)(ref RNG randomGen);
/// Generate successive time-ordered UUIDs while maintaining the state needed to distinguish nearby timestamps.
class MonotonicUUIDsFactoryImpl(bool autostartDisabledForTesting);

/// This function returns a timestamp + random based UUID aka. uuid v7.
UUID timestampRandomUUID();

/// This is a less strict parser compared to the parser used in the UUID constructor. It enforces the following rules:
UUID parseUUID(T)(T uuidString);

/// This is a less strict parser compared to the parser used in the UUID constructor. It enforces the following rules:
UUID parseUUID(Range)(ref Range uuidRange);
