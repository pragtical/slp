import std/jsbigints

## Arbitrary precision integers. * https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/BigInt
module jsbigints

  ## Constructor for `JsBigInt`.
  func big*(integer: SomeInteger): JsBigInt

  ## Alias for `'big`
  func big*(integer: cstring): JsBigInt

  ## Converts from `JsBigInt` to `cstring` representation. * `radix` Base to use for representing numeric values. https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/BigInt/toString
  func toCstring*(this: JsBigInt; radix: 2..36): cstring

  ## Converts from `JsBigInt` to `cstring` representation. https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/BigInt/toString
  func toCstring*(this: JsBigInt): cstring
  ## Wraps `this` to a signed `JsBigInt` of `bits` bits in `-2 ^ (bits - 1)` .. `2 ^ (bits - 1) - 1`. https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/BigInt/asIntN `(big("3") + big("2") ** big("66")).wrapToInt(13) == big("3")`.
  func wrapToInt*(this: JsBigInt; bits: Natural): JsBigInt
  ## Wraps `this` to an unsigned `JsBigInt` of `bits` bits in 0 .. `2 ^ bits - 1`. https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/BigInt/asUintN `(big("3") + big("2") ** big("66")).wrapToUint(66) == big("3")`.
  func wrapToUint*(this: JsBigInt; bits: Natural): JsBigInt

  ## Does not do any bounds check and may or may not return an inexact representation.
  func toNumber*(this: JsBigInt): int
  ## Change the JavaScript big integer in place by the supplied step. The default step is one.
  func inc*(this: var JsBigInt)
  ## Change the JavaScript big integer in place by the supplied step. The default step is one.
  func dec*(this: var JsBigInt)
  ## Change the JavaScript big integer in place by the supplied step. The default step is one.
  func inc*(this: var JsBigInt; amount: JsBigInt)
  ## Change the JavaScript big integer in place by the supplied step. The default step is one.
  func dec*(this: var JsBigInt; amount: JsBigInt)
  ## Return the corresponding boundary of the type’s representable range.
  proc low*(_: typedesc[JsBigInt]): JsBigInt
  ## Return the corresponding boundary of the type’s representable range.
  proc high*(_: typedesc[JsBigInt]): JsBigInt
