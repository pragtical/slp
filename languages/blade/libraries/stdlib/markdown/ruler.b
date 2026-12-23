import markdown.ruler

/**
 * Helper class, used by `markdown#core`, `markdown#block` and
 * `markdown#inline` to manage sequences of functions (rules):
 *
 * - keep rules in defined order
 * - assign the name to each rule
 * - enable/disable rules
 * - add/replace rules
 * - allow assign rules to additional named chains (in the same)
 * - caching lists of active rules
 *
 * You will not need use this class directly until write plugins. For simple
 * rules control use [[markdown.markdown.disable]], [[markdown.Markdown.enable]] and
 * [[markdown.Markdown.use]].
 */
class Ruler {

  /**
   * Replace rule by name with new function & options. Dies error if name not
   * found.
   *
   * ##### Options:
   *
   * - __alt__ - list with names of "alternate" chains.
   *
   * ##### Example
   *
   * Replace existing typographer replacement rule with new one:
   *
   * ```blade
   * import markdown as md
   *
   * md.core.ruler.at('replacements', @(state) {
   *   #...
   * })
   * ```
   *
   * @param string name: rule name to replace.
   * @param function fn: new rule function.
   * @param dict? options: new rule options (optional).
   */
  at(name, fn, options) {}

  /**
   * Add new rule to chain before one with given name. See also
   * [[markdown.Ruler.after]], [[markdown.Ruler.push]].
   *
   * ##### Options:
   *
   * - __alt__ - list with names of "alternate" chains.
   *
   * ##### Example
   *
   * ```blade
   * import markdown as md
   *
   * md.block.ruler.before('paragraph', 'my_rule', @(state) {
   *   #...
   * })
   * ```
   *
   * @param string before_name: new rule will be added before this one.
   * @param string rule_name: name of added rule.
   * @param function fn: rule function.
   * @param dict? options: rule options (optional).
   */
  before(before_name, rule_name, fn, options) {}

  /**
   * Add new rule to chain after one with given name. See also
   * [[markdown.Ruler.before]], [[markdown.Ruler.push]].
   *
   * ##### Options:
   *
   * - __alt__ - list with names of "alternate" chains.
   *
   * ##### Example
   *
   * ```blade
   * import markdown as md
   *
   * md.inline.ruler.after('text', 'my_rule', @(state) {
   *   #...
   * })
   * ```
   *
   * @param string after_name: new rule will be added after this one.
   * @param string rule_name: name of added rule.
   * @param function fn: rule function.
   * @param dict? options: rule options (optional).
   */
  after(after_name, rule_name, fn, options) {}

  /**
   * Push new rule to the end of chain. See also
   * [[markdown.Ruler.before]], [[markdown.Ruler.after]].
   *
   * ##### Options:
   *
   * - __alt__ - list with names of "alternate" chains.
   *
   * ##### Example
   *
   * ```blade
   * import markdown as md
   *
   * md.core.ruler.push('my_rule', @(state) {
   *   #...
   * })
   * ```
   *
   * @param string rule_name: name of added rule.
   * @param function fn: rule function.
   * @param dict? options: rule options (optional).
   */
  push(rule_name, fn, options) {}

  /**
   * Enable rules with given names. If any rule name not found - dies Exception.
   * Errors can be disabled by second param.
   *
   * Returns list of found rule names (if no exception happened).
   *
   * See also [[markdown.Ruler.disable]], [[markdown.Ruler.enable_only]].
   *
   * @param string|list list: list of rule names to enable.
   * @param bool ignore_invalid: set `true` to ignore errors when rule not found.
   * @returns list
   */
  enable(list, ignore_invalid) {}

  /**
   * Enable rules with given names, and disable everything else. If any rule name
   * not found - throw Error. Errors can be disabled by second param.
   *
   * See also [[markdown.Ruler.disable]], [[markdown.Ruler.enable]].
   *
   * @param string|list list: list of rule names to enable (whitelist).
   * @param bool ignore_invalid: set `true` to ignore errors when rule not found.
   */
  enable_only(list, ignore_invalid) {}

  /**
   * Disable rules with given names. If any rule name not found - throw Error.
   * Errors can be disabled by second param.
   *
   * Returns list of found rule names (if no exception happened).
   *
   * See also [[markdown.Ruler.enable]], [[markdown.Ruler.enable_only]].
   *
   * @param string|list list: list of rule names to disable.
   * @param bool ignore_invalid: set `true` to ignore errors when rule not found.
   * @returns list
   */
  disable(list, ignore_invalid) {}

  /**
   * Return list of active functions (rules) for given chain name. It analyzes
   * rules configuration, compiles caches if not exists and returns result.
   *
   * Default chain name is `''` (empty string). It can't be skipped. That's
   * done intentionally, to keep signature monomorphic for high speed.
   *
   * @param string chain_name
   * @returns string
   */
  get_rules(chain_name) {}

}
