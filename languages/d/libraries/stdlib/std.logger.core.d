import std.logger.core;

/// This functions is used at runtime to determine if a `LogLevel` is active. The same previously defined version statements are used to disable certain levels. Again the version statements are associated with a compile unit and can therefore not disable logging in other compile units. pure bool isLoggingEnabled()(LogLevel ll) @safe nothrow @nogc
bool isLoggingEnabled();
/// This function formates a `SysTime` into an `OutputRange`.
void systimeToISOString(OutputRange)(OutputRange o, const ref SysTime time);
/// This function logs data.
void log(T, string moduleName = __MODULE__);
/// This function logs data.
void log(T, string moduleName = __MODULE__);
/// This function logs data.
void log(T, string moduleName = __MODULE__);
/// This function logs data.
void log(T);
