import markdown.parser_inline

/**
 * Tokenizes paragraph content.
 *
 * @internal
 */
class InlineParser {

  /**
   * [[Ruler]] instance. Keep configuration of core rules.
   *
   * @type Ruler
   */
  var ruler

  /**
   * [[Ruler]] instance. Second ruler used for post-processing
   * (e.g. in emphasis-like rules).
   *
   * @type Ruler
   */
  var ruler2

  /**
   * Import `markdown.parser_inline` and use `instance.InlineParser()`.
   * @constructor
   */
  InlineParser() {}

  /**
   * Skip single token by running all rules in validation mode
   */
  skip_token(state) {}

  /**
   * Generate tokens for input range
   */
  tokenize(state) {}

  /**
   * Process input string and push inline tokens into `out_tokens`.
   *
   * @internal
   */
  parse(str, md, env, out_tokens) {}

  /**
   * Import `markdown.parser_inline` and use `parser_inline.State`.
   */
  var State

}
