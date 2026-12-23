import markdown.parser_core

/**
 * Top-level rules executor. Glues block/inline parsers and does intermediate
 * transformations.
 *
 * @internal
 */
class BlockCore {

  /**
   * [[Ruler]] instance. Keep configuration of core rules.
   *
   * @type Ruler
   */
  var ruler

  /**
   * Import `markdown.parser_core` and use `instance.BlockCore()`.
   * @internal
   */
  BlockCore() {}

  /**
   * Executes core chain rules.
   *
   * @internal
   */
  process(state) {}

  /**
   * Import `markdown.parser_core` and use `parser_core.State`.
   */
  var State

}
