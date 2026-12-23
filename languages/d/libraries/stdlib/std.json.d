import std.json;

/// Parses a serialized string and returns a tree of JSON values. Throws: `JSONException` if string does not follow the JSON grammar or the depth exceeds the max depth, `ConvException` if a number in the input cannot be represented by a native D type. Params: json = json-formatted string to parse maxDepth = maximum depth of nesting allowed, -1 disables depth checking options = enable decoding string representations of NaN/Inf as float values
JSONValue parseJSON(T)(T json, int maxDepth = -1, JSONOptions options = JSONOptions.none);

/// Parses a serialized string and returns a tree of JSON values. Throws: `JSONException` if the depth exceeds the max depth. Params: json = json-formatted string to parse options = enable decoding string representations of NaN/Inf as float values
JSONValue parseJSON(T)(T json, JSONOptions options);

/// Takes a tree of JSON values and returns the serialized string.
string toJSON(const ref JSONValue root, in bool pretty = false, in JSONOptions options = JSONOptions.none);
/// Takes a tree of JSON values and returns the serialized string.
void toJSON(Out);
