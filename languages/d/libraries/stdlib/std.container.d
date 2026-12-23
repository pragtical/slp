import std.container;
/// Keep the source container alive while a range over its elements is in use.
struct TotalContainer(T);
