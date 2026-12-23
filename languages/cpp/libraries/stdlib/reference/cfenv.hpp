/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_ALL_EXCEPT
/// The macro constant FE_DFL_ENV expands to an expression of type const std::fenv_t*, which points to a full copy of the default floating-point environment, that is, the environment as loaded at program startup.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_DFL_ENV)
#define FE_DFL_ENV
/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_DIVBYZERO
/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with std::fesetround and std::fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_round)
#define FE_DOWNWARD
/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_INEXACT
/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_INVALID
/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_OVERFLOW
/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with std::fesetround and std::fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_round)
#define FE_TONEAREST
/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with std::fesetround and std::fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_round)
#define FE_TOWARDZERO
/// All these macro constants (except FE_ALL_EXCEPT) expand to integer constant expressions that are distinct powers of 2, which uniquely identify all supported floating-point exceptions. Each macro is defined only if it is supported.
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_exceptions)
#define FE_UNDERFLOW
/// Each of these macro constants expands to a nonnegative integer constant expression, which can be used with std::fesetround and std::fegetround to indicate one of the supported floating-point rounding modes. 
/// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/FE_round)
#define FE_UPWARD
/// Qualify names in `std` after including `<cfenv>`.
namespace std {
  /// Attempts to clear the floating-point exceptions that are listed in the bitmask argument excepts, which is a bitwise OR of the floating point exception macros.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feclearexcept)
  int feclearexcept(int excepts);
  /// Manages the status of the floating-point environment.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feenv)
  int fegetenv(std::fenv_t* envp);
  /// Attempts to obtain the full contents of the floating-point exception flags that are listed in the bitmask argument excepts, which is a bitwise OR of the floating point exception macros.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feexceptflag)
  int fegetexceptflag(std::fexcept_t* flagp, int excepts);
  /// Manages the floating-point rounding direction.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feround)
  int fegetround();
  /// First, saves the current floating-point environment to the object pointed to by envp (similar to std::fegetenv), then clears all floating-point status flags, and then installs the non-stop mode: future floating-point exceptions will not interrupt execution (will not trap), until the floating-point environment is restored by std::feupdateenv or std::fesetenv.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feholdexcept)
  int feholdexcept(std::fenv_t* envp);
  /// Include `<cfenv>` to use `std::fenv_t`.
  class fenv_t;
  /// Attempts to raise all floating point exceptions listed in excepts (a bitwise OR of the floating point exception macros). 
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feraiseexcept)
  int feraiseexcept(int excepts);
  /// Manages the status of the floating-point environment.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feenv)
  int fesetenv(const std::fenv_t* envp);
  /// Attempts to obtain the full contents of the floating-point exception flags that are listed in the bitmask argument excepts, which is a bitwise OR of the floating point exception macros.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feexceptflag)
  int fesetexceptflag(const std::fexcept_t* flagp, int excepts);
  /// Manages the floating-point rounding direction.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feround)
  int fesetround(int round);
  /// Determines which of the specified subset of the floating point exceptions are currently set. The argument excepts is a bitwise OR of the floating point exception macros.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/fetestexcept)
  int fetestexcept(int excepts);
  /// First, remembers the currently raised floating-point exceptions, then restores the floating-point environment from the object pointed to by envp (similar to std::fesetenv), then raises the floating-point exceptions that were saved.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/fenv/feupdateenv)
  int feupdateenv(const std::fenv_t* envp);
  /// Include `<cfenv>` to use `std::fexcept_t`.
  class fexcept_t;
}
