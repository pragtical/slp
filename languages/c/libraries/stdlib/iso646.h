/// **C95** Logical `&&`. In `p and p->ready` the second test runs only if `p` is non-null.
#define and

/// **C95** Compound bitwise AND. Use `flags and_eq mask` to keep only selected bits.
#define and_eq

/// **C95** Bitwise `&`. The expression `flags bitand mask` selects bits in both operands.
#define bitand

/// **C95** Bitwise `|`. Combine independent flags with `readable bitor writable`.
#define bitor

/// **C95** Bitwise `~`. Use `compl mask` to invert bits after integer promotion.
#define compl

/// **C95** Logical `!`. The expression `not value` yields 1 for zero and 0 otherwise.
#define not

/// **C95** Inequality `!=`. Use `p not_eq NULL` to test a pointer before dereferencing.
#define not_eq

/// **C95** Logical `||`. In `ready or poll()`, a true first operand skips the call.
#define or

/// **C95** Compound bitwise OR. Use `flags or_eq mask` to set selected bits.
#define or_eq

/// **C95** Bitwise `^`. The expression `x xor y` selects bits where the operands differ.
#define xor

/// **C95** Compound bitwise XOR. Toggle selected bits with `flags xor_eq mask`.
#define xor_eq
