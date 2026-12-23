import markdown.token

/**
 * class Token
 *
 * @serializable
 */
class Token {

  /**
   * Type of the token (string, e.g. "paragraph_open")
   *
   * @type string
   */
  var type

  /**
   * html tag name, e.g. "p"
   *
   * @type string
   */
  var tag

  /**
   * Html attributes. Format: `[ [ name1, value1 ], [ name2, value2 ] ]`.
   *
   * @type list
   */
  var attrs

  /**
   * Source map info. Format: `[ line_begin, line_end ]`.
   *
   * @type list
   */
  var map

  /**
   * Level change (number in {-1, 0, 1} set), where:
   *
   * -  `1` means the tag is opening
   * -  `0` means the tag is self-closing
   * - `-1` means the tag is closing
   *
   * @type number
   */
  var nesting

  /**
   * nesting level, the same as `state.level`.
   *
   * @type number
   */
  var level

  /**
   * A list of child nodes (inline and img tokens).
   *
   * @type list
   */
  var children

  /**
   * In a case of self-closing tag (code, html, fence, etc.),
   * it has contents of this tag.
   *
   * @type string
   */
  var content

  /**
   * '*' or '_' for emphasis, fence string for fence, etc.
   *
   * @type string
   */
  var markup

  /**
   * Additional information:
   *
   * - Info string for "fence" tokens
   * - The value "auto" for autolink "link_open" and "link_close" tokens
   * - The string value of the item marker for ordered-list "list_item_open" tokens
   *
   * @type string
   */
  var info

  /**
   * A place for plugins to store an arbitrary data.
   *
   * @type dict
   */
  var meta

  /**
   * True for block-level tokens, false for inline tokens.
   * Used in renderer to calculate line breaks.
   *
   * @type bool
   */
  var block

  /**
   * If it's true, ignore this element when rendering. Used for tight lists
   * to hide paragraphs.
   *
   * @type bool
   */
  var hidden

  /**
   * Import `markdown.token` and use `instance.Token(type, tag, nesting)`.
   * @constructor
   */
  Token(type, tag, nesting) {}

  /**
   * Search attribute index by name.
   *
   * @type number
   */
  attr_index(name) {}

  /**
   * Add `[ name, value ]` attribute to list. Init attrs if necessary
   */
  attr_push(attr_data) {}

  /**
   * Set `name` attribute to `value`. Override old value if exists.
   */
  attr_set(name, value) {}

  /**
   * Get the value of attribute `name`, or nil if it does not exist.
   */
  attr_get(name) {}

  /**
   * Join value to existing attribute via space. Or create new attribute if not
   * exists. Useful to operate with token classes.
   */
  attr_join(name, value) {}

  /**
   * Returns the Token properties as a dictionary.
   *
   * @returns dict
   */
  to_dict() {}

}
