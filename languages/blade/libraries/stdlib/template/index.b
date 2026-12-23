import template

/**
 * Import `template` and use `template.void_tags`.
 */
var void_tags

/**
 * Template string and file processing class.
 *
 * ##### Usage
 *
 * You can render templates directly from strings
 *
 * ```blade
 * import template
 * var tpl = template()
 *
 * tpl.render_string('{{ name }}', {name: 'John Doe'})
 * ```
 *
 * Or from files located in your defined root directory. See [[Template.set_root]]
 *
 * ```blade
 * tpl.render('my_template', {name: 'John Doe'})
 * ```
 *
 * You can enable initialize your templates with the auto_init option to allow
 * [[Template]] create the root directory if it does not exist. The default root
 * directory is a directory "`templates`" in the current working directory.
 *
 * For example,
 *
 * ```blade
 * var tpl = template(true)
 *
 * # Optionally set the root directory to another directory.
 * tpl.set_root('/my/custom/path')
 * ```
 *
 * The root directory will become the root search path for the `<include />` tag.
 *
 * The default extension for a template file is the `.html` extension. This extension
 * allows furnishes the interoperability between Blade's Wire templates and HTML5 since the
 * former is based on the later anyway and allows us to leverage the already near
 * omnipresent support that HTML files have had over the years. This behavior can be
 * changed using the [[Template.set_extension]] function to change the extension to any
 * desired string.
 *
 * For example,
 *
 * ```blade
 * tpl.set_extension('.wire')
 *
 * # render a template from file
 * tpl.render('welcome')
 * ```
 *
 * This will cause [[Template.render]] to look for the file "`welcome.wire`" in the root
 * directory and will return an error if the file could not be found and no file matches
 * exactly "`welcome`" in the directory.
 */
class Template {

  /**
   * The constructor of the Template class.
   *
   * @param bool auto_init: A boolean flag to control whether template root
   *    directory will be automatically created on [[Template.set_root]] or
   *    [[Template.render]].
   * @constructor
   */
  Template(auto_init) {}

  /**
   * Set the template files root directory for [[Template.render]]. Returns `true` if
   * the directory was automatically created (See [[Template._auto_init]]) or `false`
   * if it wasn't.
   *
   * If your template contains or will contain an `<include />` tag, the path given
   * here will become the root of the include search path.
   *
   * @param string path
   * @returns bool
   */
  set_root(path) {}

  /**
   * Sets the default file extension to be used when [[Template.render]] and/or the
   * `<include />` tag searches for template files in the root directory when the path
   * given does not match an existing file and does not end with another extension.
   *
   * @param string ext
   */
  set_extension(ext) {}

  /**
   * Registers a function that can be used to process variables in the template.
   * The given function must accept a minimum of one argument which will receive
   * the value of the value to be processed and at most two arguments, the second of
   * which will receive arguments passed to the function as a string.
   *
   * ##### Example
   *
   * ```blade
   * def firstname_function(value) {
   *   return value.split(' ')[0]
   * }
   *
   * tpl.register_function('firstname', firstname_function)
   * ```
   *
   * The registered function can be used in the template to process variables.
   * For example,
   *
   * ```wire
   * <div>{{ my_user|firstname }}</div>
   * ```
   *
   * @param string name
   * @param function function
   */
  register_function(name, function) {}

  /**
   * Registers a custom HTML element for the template. The function passed must
   * take exactly two (2) arguments the first of which will receive the the
   * template object itself and the second the HTML as an object of {{html}}.
   *
   * ##### Example
   *
   * ```blade
   * def inline_input(wire, value) {
   *   return ...
   * }
   *
   * tpl.register_element('inline-input', my_custom_function)
   * ```
   *
   * The above registered element can then be used in the template. For example,
   *
   * ```wire
   * <inline-input value="{{ my_var }}" />
   * ```
   *
   * @param string name
   * @param function(2) element
   */
  register_element(name, element) {}

  /**
   * Process and render template contained in the given string. The variables
   * dictionary is used to pass variable data to the template being processed.
   *
   * If a variable is required in the template and is missing in the variables
   * dictionary or the variables dictionary was not passed to the `render_string()`
   * call, the process dies with an Exception. The third argument allows specifying
   * the source file/path of the template being processed and will default to
   * `<source>` when not passed.
   *
   * The path argument may be of important if the string was read from a file or a
   * similar source to provide information on the source of wrong template data such as
   * line and column information.
   *
   * ##### Example
   *
   * ```blade
   * tpl.render_string('<div>{{ name }}</div>', {name: 'Johnson'})
   * ```
   *
   * The above template should return
   *
   * ```wire
   * <div>Johnson</div>
   * ```
   *
   * @param string source
   * @param dict? variables
   * @param string? path
   * @returns string
   */
  render_string(source, variables, path) {}

  /**
   * Process and render template contained in the given template file. The template
   * path should be a path relative to the root directory (See [[Template]]) and may
   * or not carry any extension. If the template file uses the template _extension_
   * (default: `.html`), the path argument may exclude the extension from the path
   * altogether provided there is a file with a matching name that may or not have the
   * default extension (See [[Template.set_extension]]).
   *
   * The variables dictionary is used to pass variable data to the template being
   * processed and behaves exactly the same way as with [[Template.render_string]].
   *
   * ##### Example
   *
   * ```blade
   * tpl.render('my_template')
   * ```
   *
   * The above example renders the template as is and will raise if any variable is found in it.
   * You can pass a variable the same way you do with [[Template.render_string]].
   *
   * @param string path
   * @param dict? variables
   * @returns string
   */
  render(path, variables) {}

}

/**
 * Default function exporting the [[Template]] class that allows function
 * initialization. See [[Template]].
 *
 * @param bool auto_init
 * @default
 */
def template(auto_init) {}
