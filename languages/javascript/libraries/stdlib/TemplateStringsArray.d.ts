/**
 * Extends `ReadonlyArray` with template strings array behavior. Members include `raw`.
 */
declare class TemplateStringsArray extends ReadonlyArray {

  /**
   * Required raw for `TemplateStringsArray`. Supply the field as `raw: readonly string[]`.
   */
  raw: readonly string[];
}
