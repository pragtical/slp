import std/fenv

## Floating-point environment. Handling of floating-point rounding and exceptions (overflow, division by zero, etc.). The types, vars and procs are bindings for the C standard library [<fenv.h>](https://en.cppreference.com/w/c/numeric/fenv) header.
module fenv

  ## Clear the supported exceptions represented by `excepts`.
  proc feclearexcept*(excepts: cint): cint
  ## Store implementation-defined representation of the exception flags indicated by `excepts` in the object pointed to by `flagp`.
  proc fegetexceptflag*(flagp: ptr Tfexcept, excepts: cint): cint

  ## Raise the supported exceptions represented by `excepts`.
  proc feraiseexcept*(excepts: cint): cint
  ## Set complete status for exceptions indicated by `excepts` according to the representation in the object pointed to by `flagp`.
  proc fesetexceptflag*(flagp: ptr Tfexcept, excepts: cint): cint

  ## Determine which of subset of the exceptions specified by `excepts` are currently set.
  proc fetestexcept*(excepts: cint): cint

  ## Get current rounding direction.
  proc fegetround*(): cint

  ## Establish the rounding direction represented by `roundingDirection`.
  proc fesetround*(roundingDirection: cint): cint

  ## Store the current floating-point environment in the object pointed to by `envp`.
  proc fegetenv*(envp: ptr Tfenv): cint

  ## Save the current environment in the object pointed to by `envp`, clear exception flags and install a non-stop mode (if available) for all exceptions.
  proc feholdexcept*(envp: ptr Tfenv): cint

  ## Establish the floating-point environment represented by the object pointed to by `envp`.
  proc fesetenv*(a1: ptr Tfenv): cint

  ## Save current exceptions in temporary storage, install environment represented by object pointed to by `envp` and raise exceptions according to saved exceptions.
  proc feupdateenv*(envp: ptr Tfenv): cint

  ## Number of digits (in base `floatingPointRadix`) in the mantissa of 32-bit floating-point numbers.
  template mantissaDigits*(T: typedesc[float32]): int

  ## Number of decimal digits that can be represented in a 32-bit floating-point type without losing precision.
  template digits*(T: typedesc[float32]): int

  ## Minimum (negative) exponent for 32-bit floating-point numbers.
  template minExponent*(T: typedesc[float32]): int

  ## Maximum (positive) exponent for 32-bit floating-point numbers.
  template maxExponent*(T: typedesc[float32]): int

  ## Minimum (negative) exponent in base 10 for 32-bit floating-point numbers.
  template min10Exponent*(T: typedesc[float32]): int

  ## Maximum (positive) exponent in base 10 for 32-bit floating-point numbers.
  template max10Exponent*(T: typedesc[float32]): int

  ## The smallest positive (nonzero) number that can be represented in a 32-bit floating-point type.
  template minimumPositiveValue*(T: typedesc[float32]): float32

  ## The largest positive number that can be represented in a 32-bit floating-point type.
  template maximumPositiveValue*(T: typedesc[float32]): float32

  ## The difference between 1.0 and the smallest number greater than 1.0 that can be represented in a 32-bit floating-point type.
  template epsilon*(T: typedesc[float32]): float32

  ## Number of digits (in base `floatingPointRadix`) in the mantissa of 64-bit floating-point numbers.
  template mantissaDigits*(T: typedesc[float64]): int

  ## Number of decimal digits that can be represented in a 64-bit floating-point type without losing precision.
  template digits*(T: typedesc[float64]): int

  ## Minimum (negative) exponent for 64-bit floating-point numbers.
  template minExponent*(T: typedesc[float64]): int

  ## Maximum (positive) exponent for 64-bit floating-point numbers.
  template maxExponent*(T: typedesc[float64]): int

  ## Minimum (negative) exponent in base 10 for 64-bit floating-point numbers.
  template min10Exponent*(T: typedesc[float64]): int

  ## Maximum (positive) exponent in base 10 for 64-bit floating-point numbers.
  template max10Exponent*(T: typedesc[float64]): int

  ## The smallest positive (nonzero) number that can be represented in a 64-bit floating-point type.
  template minimumPositiveValue*(T: typedesc[float64]): float64

  ## The largest positive number that can be represented in a 64-bit floating-point type.
  template maximumPositiveValue*(T: typedesc[float64]): float64

  ## The difference between 1.0 and the smallest number greater than 1.0 that can be represented in a 64-bit floating-point type.
  template epsilon*(T: typedesc[float64]): float64
