import std/rationals

## This module implements rational numbers, consisting of a numerator and a denominator. The denominator can not be 0.
module rationals

  ## Reduces the rational number `x`, so that the numerator and denominator have no common divisors other than 1 (and -1). If `x` is 0, raises `DivByZeroDefect`.
  func reduce*(x: var Rational[T])

  ## Creates a new rational number with numerator `num` and denominator `den`. `den` must not be 0.
  func initRational*(num, den: T): Rational[T]

  ## Converts some integer `x` to a rational number.
  func toRational*(x: T): Rational[T]

  ## Converts a rational number `x` to a `float`.
  func toFloat*(x: Rational[T]): float

  ## Converts a rational number `x` to an `int`. Conversion rounds towards 0 if `x` does not contain an integer value.
  func toInt*(x: Rational[T]): int

  ## Calculates the reciprocal of `x` (`1/x`). If `x` is 0, raises `DivByZeroDefect`.
  func reciprocal*(x: Rational[T]): Rational[T]

  ## Compares two rationals. Returns * a value less than zero, if `x < y` * a value greater than zero, if `x > y` * zero, if `x == y`
  func cmp*(x, y: Rational): int

  ## Returns the absolute value of `x`.
  func abs*(x: Rational[T]): Rational[T]

  ## Computes the rational floor division.
  func floorDiv*(x, y: Rational[T]): T

  ## Computes the rational modulo by floor division (modulo).
  func floorMod*(x, y: Rational[T]): Rational[T]

  ## Computes the hash for the rational `x`.
  func hash*(x: Rational[T]): Hash
