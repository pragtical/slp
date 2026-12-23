import std.csv;
/// Read comma-separated records lazily. The requested record type controls how each field is converted. `csvReader(c).map!array.array == [["foo", "bar"]]`.
auto csvReader(Contents = string,Malformed ErrorLevel = Malformed.throwException, Range, Separator = char);
