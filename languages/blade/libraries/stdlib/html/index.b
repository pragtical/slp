import html

/**
 * Decodes an HTML string into a list of nodes (described above)
 * representing the structure of the HTML document.
 *
 * The _options_ argument is an optional argument that allows the caller
 * to modify how HTML is decoded using one or more of the HTML options
 * described above. For example, one can pass the `void_tags` option to
 * declare a custom tag as self-closing and thus avoid an error from not
 * closing such tags.
 *
 * Example,
 *
 * ```blade
 * import html
 * echo html.decode('<p>Hello World!</p>')
 * ```
 *
 * The code above should output the following:
 *
 * ```
 * [{type: element, name: p, attributes: [], children: [{type: text, content: Hello World!}]}]
 * ```
 *
 * You can include information about the position of the node in the source by setting the
 * `with_position` option to `true`.
 *
 * For example:
 *
 * ```blade
 * import html
 * echo html.decode('<img>', {with_position: true})
 * ```
 *
 * The code should output the nodes with the position information.
 *
 * ```
 * [{type: element, name: img, attributes: [], children: [], position: {start: {index: 0, line: 1, column: 1}, end: {index: 5, line: 1, column: 6}}}]
 * ```
 *
 * @param string str
 * @param dict? options
 * @returns list
 */
def decode(str, options) {}

/**
 * Encodes the list of `elements` into an HTML string.
 *
 * The _options_ argument is an optional argument that allows the caller
 * to modify how HTML is encoded using one or more of the HTML options
 * described above. For example, one can pass the `void_tags` option to
 * declare a custom tag as self-closing.
 *
 * @param list nodes
 * @param dict? options
 * @returns string
 */
def encode(nodes, options) {}
