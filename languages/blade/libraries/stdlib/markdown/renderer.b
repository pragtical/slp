import markdown.renderer

/**
 * Import `markdown.renderer` and use `renderer.default_rules`.
 */
var default_rules

/**
 * Generates HTML from parsed token stream. Each instance has independent
 * copy of rules. Those can be rewritten with ease. Also, you can add new
 * rules if you create plugin and adds new token types.
 */
class Renderer {

  /**
   * Contains render rules for tokens. Can be updated and extended.
   *
   * ##### Example
   *
   * ```blade
   * import markdown as md
   *
   * md.renderer.rules.strong_open  = @{ return '<b>' }
   * md.renderer.rules.strong_close = @{ return '</b>' }
   *
   * var result = md.render_inline(...)
   * ```
   *
   * Each rule is called as independent static function with fixed signature:
   *
   * ```blade
   * def my_token_render(tokens, idx, options, env, renderer) {
   *   # ...
   *   return rendered_hTML
   * }
   * ```
   *
   * @type dict
   */
  var rules

  /**
   * Render token attributes to string.
   *
   * @param Token token
   * @returns string
   */
  render_attrs(token) {}

  /**
   * Default token renderer. Can be overriden by custom function
   * in [[markdown.Renderer.rules]].
   *
   * @param list tokens: list of tokens
   * @param number idx: token index to render
   * @param dict options: params of parser instance
   * @returns string
   */
  render_token(tokens, idx, options) {}

  /**
   * The same as [[markdown.Renderer.render]], but for single token of `inline` type.
   *
   * @param list tokens: list on block tokens to render
   * @param dict options: params of parser instance
   * @param dict env: additional data from parsed input (references, for example)
   * @returns string
   */
  render_inline(tokens, options, env) {}

  /**
   * Special kludge for image `alt` attributes to conform CommonMark spec.
   * Don't try to use it! Spec requires to show `alt` content with stripped markup,
   * instead of simple escaping.
   *
   * @param list tokens: list on block tokens to render
   * @param dict options: params of parser instance
   * @param dict env: additional data from parsed input (references, for example)
   * @returns string
   * @internal
   */
  render_inline_as_text(tokens, options, env) {}

  /**
   * Takes token stream and generates HTML. Probably, you will never need to call
   * this method directly.
   *
   * @param list tokens: list on block tokens to render
   * @param dict options: params of parser instance
   * @param dict env: additional data from parsed input (references, for example)
   * @returns string
   */
  render(tokens, options, env) {}

}
