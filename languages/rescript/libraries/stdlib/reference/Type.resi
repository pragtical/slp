/** Use `Type` from the ReScript standard library. */
module Type: {

  /** `typeof(someValue)` */
  let typeof: ('a) => t

  /** `classify(anyValue)` Classifies a JavaScript value. */
  let classify: ('a) => t

  /** `ignore(type)` ignores the provided type and returns unit. */
  let ignore: (t) => unit

}
