/** Use `TaggedTemplate` from the ReScript standard library. */
module TaggedTemplate: {

  /** `make(tag)` lifts a plain ReScript function of the tag-function shape `(array<string>, array<'param>) => 'output` into a `t<'param, 'output>`, so it can itself be used with tagged-template backtick syntax — emitting real JavaScript tagged-template syntax at every call site. */
  let make: ((array<string>, array<'param>) => 'output) => t<'param, 'output>

}
