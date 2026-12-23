import markdown.inline.inline_state

/**
 * Import `markdown.inline.inline_state` and use `inline_state.InlineState`.
 */
class InlineState {

  /**
   * Stores { start: end } pairs. Useful for backtrack
   * optimization of pairs parse (emphasis, strikes).
   *
   * @type dict
   */
  var cache

  /**
   * List of emphasis-like delimiters for current tag.
   *
   * @type list
   */
  var delimiters

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.backticks`.
   */
  var backticks

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.backticks_scanned`.
   */
  var backticks_scanned

  /**
   * Counter used to disable inline linkify execution
   * inside <a> and markdown links.
   *
   * @type number
   */
  var link_level

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.level`.
   */
  var level

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.pending_level`.
   */
  var pending_level

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.pos`.
   */
  var pos

  /**
   * Import `markdown.inline.inline_state` and use `instance.InlineState(src, md, env, out_tokens)`.
   * @constructor
   */
  InlineState(src, md, env, out_tokens) {}

  /**
   * Flush pending text.
   *
   * @returns Token
   */
  push_pending() {}

  /**
   * Push new token to "stream".
   * If pending text exists - flush it as text token
   */
  push(type, tag, nesting) {}

  /**
   * Scan a sequence of emphasis-like markers, and determine whether
   * it can start an emphasis sequence or end an emphasis sequence.
   *
   *   - `start` - position to scan from (it should point at a valid marker)
   *   - `can_split_word` - determine if these markers can be found inside a word
   */
  scan_delims(start, can_split_word) {}

  /**
   * Import `markdown.inline.inline_state` and use `inline_state.Token`.
   */
  var Token

}
