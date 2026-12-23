import markdown.parser_block

/**
 * Block-level tokenizer.
 *
 * @internal
 */
class BlockParser {

  /**
   * [[Ruler]] instance. Keep configuration of block rules.
   *
   * @type Ruler
   */
  var ruler

  /**
   * Import `markdown.parser_block` and use `instance.BlockParser()`.
   * @constructor
   */
  BlockParser() {}

  /**
   * Generate tokens for input range
   */
  tokenize(state, start_line, end_line) {}

  /**
   * Process input string and push block tokens into `out_tokens`.
   *
   * @internal
   */
  parse(src, md, env, out_tokens) {}

  /**
   * Import `markdown.parser_block` and use `parser_block.State`.
   */
  var State

}
