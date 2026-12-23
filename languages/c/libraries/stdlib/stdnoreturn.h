/// **C11** Declare a function that never returns to its caller, for example
/// `noreturn void fatal(const char *message);`. Returning normally from that
/// function is undefined. Prefer `[[noreturn]]` in C23.
#define noreturn
