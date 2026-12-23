/// Error code for the calling thread. Inspect it only when the operation’s contract
/// indicates an error.
#define errno
/// Domain error code. A math function can set `errno` to this for inputs outside its
/// domain.
#define EDOM
/// Range error code. Check it after a conversion such as `strtol` when overflow is
/// possible.
#define ERANGE
