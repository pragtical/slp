import std.exception;

/// Asserts that the given expression does `not` throw the given type of `Throwable`. If a `Throwable` of the given type is thrown, it is caught and does not escape assertNotThrown. Rather, an `AssertError` is thrown. However, any other `Throwable`s will escape.
auto assertNotThrown(T : Throwable = Exception, E);

/// Asserts that the given expression throws the given type of `Throwable`. The `Throwable` is caught and does not escape assertThrown. However, any other `Throwable`s `will` escape, and if no `Throwable` of the given type is thrown, then an `AssertError` is thrown.
void assertThrown(T : Throwable = Exception, E);
/// Return the checked value when the condition succeeds, otherwise throw an exception carrying the supplied diagnostic. `enforce(123) == 123`.
T enforce(T, Dg, string file = __FILE__, size_t line = __LINE__);
/// Return the checked value when the condition succeeds, otherwise throw an exception carrying the supplied diagnostic. `enforce(123) == 123`.
T enforce(T)(T value, lazy Throwable ex);

/// Catches and returns the exception thrown from the given expression. If no exception is thrown, then null is returned and `result` is set to the result of the expression.
T collectException(T = Exception, E)(lazy E expression, ref E result);

/// Catches and returns the exception thrown from the given expression. If no exception is thrown, then null is returned. `E` can be `void`.
T collectException(T : Throwable = Exception, E)(lazy E expression);

/// Catches the exception thrown from the given expression and returns the msg property of that exception. If no exception is thrown, then null is returned. `E` can be `void`.
string collectExceptionMsg(T = Exception, E)(lazy E expression);

/// Wraps a possibly-throwing expression in a `nothrow` wrapper so that it can be called by a `nothrow` function.
T assumeWontThrow(T);

/// Checks whether a given source object contains pointers or references to a given target object.
bool doesPointTo(S, T, Tdummy=void)(auto ref const S source, ref const T target);

/// Checks whether a given source object contains pointers or references to a given target object.
bool doesPointTo(S, T)(auto ref const shared S source, ref const shared T target);
/// Test whether the first object may contain a reference into the second. A positive result can be conservative.
bool mayPointTo(S, T, Tdummy=void)(auto ref const S source, ref const T target);
/// Test whether the first object may contain a reference into the second. A positive result can be conservative.
bool mayPointTo(S, T)(auto ref const shared S source, ref const shared T target);
/// Check at compile time that the expression can be evaluated by the compiler’s function interpreter.
void assertCTFEable(alias dg)();

/// Handle exceptions thrown from range primitives.
auto handle(E : Throwable, RangePrimitive primitivesToHandle, alias handler, Range)(Range input);
