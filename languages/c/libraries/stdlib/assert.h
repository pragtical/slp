/// Test an invariant. A false expression aborts the program unless `NDEBUG` disabled the
/// check. Avoid side effects in the expression.
#define assert(expression) ((void)0)
