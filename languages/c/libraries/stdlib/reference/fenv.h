/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_ALL_EXCEPT

/// The macro constant FE_DFL_ENV expands to an expression of type const fenv_t*, which points to a full copy of the default floating-point environment, that is, the environment as loaded at program startup.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_DFL_ENV)
#define FE_DFL_ENV

/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_DIVBYZERO

/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with fesetround and fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_round)
#define FE_DOWNWARD

/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_INEXACT

/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_INVALID

/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_OVERFLOW

/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with fesetround and fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_round)
#define FE_TONEAREST

/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with fesetround and fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_round)
#define FE_TOWARDZERO

/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is only defined if it is supported.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_exceptions)
#define FE_UNDERFLOW

/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with fesetround and fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/FE_round)
#define FE_UPWARD

/// Attempts to clear the floating-point exceptions that are listed in the bitmask argument excepts, which is a bitwise OR of the floating-point exception macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feclearexcept)
int feclearexcept(int excepts);

/// Attempts to store the status of the floating-point environment in the object pointed to by envp.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feenv)
int fegetenv(fenv_t* envp);

/// Attempts to obtain the full contents of the floating-point exception flags that are listed in the bitmask argument excepts, which is a bitwise OR of the floating-point exception macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feexceptflag)
int fegetexceptflag(fexcept_t* flagp, int excepts);

/// Attempts to establish the floating-point rounding direction equal to the argument round, which is expected to be one of the floating-point rounding macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feround)
int fegetround();

/// First, saves the current floating-point environment to the object pointed to by envp (similar to fegetenv), then clears all floating-point status flags, and then installs the non-stop mode: future floating-point exceptions will not interrupt execution (will not trap), until the floating-point environment is restored by feupdateenv or fesetenv.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feholdexcept)
int feholdexcept(fenv_t* envp);

/// Store a floating-point environment with `fegetenv` and restore it with `fesetenv`.
typedef struct fenv_t fenv_t;

/// Attempts to raise all floating-point exceptions listed in excepts (a bitwise OR of the floating-point exception macros). 
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feraiseexcept)
int feraiseexcept(int excepts);

/// Attempts to store the status of the floating-point environment in the object pointed to by envp.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feenv)
int fesetenv(const fenv_t* envp);

/// Attempts to obtain the full contents of the floating-point exception flags that are listed in the bitmask argument excepts, which is a bitwise OR of the floating-point exception macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feexceptflag)
int fesetexceptflag(const fexcept_t* flagp, int excepts);

/// Attempts to establish the floating-point rounding direction equal to the argument round, which is expected to be one of the floating-point rounding macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feround)
int fesetround(int round);

/// Determines which of the specified subset of the floating-point exceptions are currently set. The argument excepts is a bitwise OR of the floating-point exception macros.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/fetestexcept)
int fetestexcept(int excepts);

/// First, remembers the currently raised floating-point exceptions, then restores the floating-point environment from the object pointed to by envp (similar to fesetenv), then raises the floating-point exceptions that were saved.
/// [cppreference](https://en.cppreference.com/w/c/numeric/fenv/feupdateenv)
int feupdateenv(const fenv_t* envp);

/// Opaque representation of floating-point status flags. Exchange it with `fegetexceptflag` and `fesetexceptflag`.
typedef struct fexcept_t fexcept_t;
