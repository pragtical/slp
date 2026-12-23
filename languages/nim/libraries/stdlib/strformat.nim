import std/strformat

## String `interpolation`:idx: / `format`:idx: inspired by Python's f-strings.
module strformat

  ## Aligns `s` using the `fill` char. This is only of interest if you want to write a custom `format` proc that should support the standard format specifiers.
  proc alignString*(s: string, minimumWidth: int; align = '\0'; fill = ' '): string

  ## Standard format implementation for `SomeFloat`. It makes little sense to call this directly, but it is required to exist by the `&` macro.
  proc formatValue*(result: var string; value: SomeFloat; specifier: static string)

  ## Standard format implementation for `SomeFloat`. It makes little sense to call this directly, but it is required to exist by the `&` macro.
  proc formatValue*(result: var string; value: SomeFloat; specifier: string)

  ## Standard format implementation for `string`. It makes little sense to call this directly, but it is required to exist by the `&` macro.
  proc formatValue*(result: var string; value: string; specifier: static string)

  ## Standard format implementation for `string`. It makes little sense to call this directly, but it is required to exist by the `&` macro.
  proc formatValue*(result: var string; value: string; specifier: string)

  ## Interpolates `pattern` using symbols in scope.
  template fmt*(pattern: static string; openChar: static char, closeChar: static char): string

  ## Alias for `fmt(pattern, '{', '}')`.
  template fmt*(pattern: static string): untyped
