import groovy.text.markup.BaseTemplate;

/** Use `groovy.text.markup.BaseTemplate` to access these members. */
class BaseTemplate {

  /** Renders the supplied object using its Object.toString method inside a comment markup block (<!-- ... -->). The object is rendered as is, unescaped. */
  BaseTemplate comment(Object cs);

  /** Wraps a closure so that it can be used as a prototype for inclusion in layouts. This is useful when you want to use a closure in a model, but that you don't want to render the result of the closure but instead call it as if it was a specification of a template fragment. */
  Closure contents(Closure cl);

  /** Renders an embedded template as a fragment. Fragments are cached in a template, meaning that if you use the same fragment in a template, it will only be compiled once, but once per template instance. This is less performant than using layout(Map, String). */
  Object fragment(Map model, String templateText);

  /** Returns the model currently exposed to the template. */
  Map getModel();

  /** Convenience method to return the current writer instance. */
  Writer getOut();

  /** Includes contents of another file, not as a template but as escaped text. */
  void includeEscaped(String templatePath);

  /** Includes another template inside this template. */
  void includeGroovy(String templatePath);

  /** Includes contents of another file, not as a template but as unescaped text. */
  void includeUnescaped(String templatePath);

  /** Imports a template and renders it using the specified model, allowing fine-grained composition of templates and layouting. This works similarly to a template include but allows a distinct model to be used. This version doesn't inherit the model from the parent. If you need model inheritance, see layout(Map, String, boolean). */
  Object layout(Map model, String templateName);

  /** Imports a template and renders it using the specified model, allowing fine-grained composition of templates and layouting. This works similarly to a template include but allows a distinct model to be used. If the layout inherits from the parent model, a new model is created, with the values from the parent model, eventually overridden with those provided specifically for this layout. */
  Object layout(Map model, String templateName, boolean inheritModel);

  /** This is the main method responsible for writing a tag and its attributes. The arguments may be: */
  Object methodMissing(String tagName, Object args);

  /** Adds a new line to the output. The new line string can be configured by TemplateConfiguration.setNewLineString */
  void newLine();

  /** Renders processing instructions. The supplied map contains all elements to be rendered as processing instructions. The key is the name of the element, the value is either a map of attributes, or an object to be rendered directly. For example: */
  BaseTemplate pi(Map<?, ?> attrs);

  /** Executes the compiled template body. */
  Object run();

  /** Renders the supplied closure into an in-memory buffer and returns the resulting text. */
  String stringOf(Closure cl);

  /** Renders this template to a string by writing it to an in-memory buffer. */
  String toString();

  /** Escapes the string representation of the supplied object if it derives from CharSequence, otherwise returns the object itself. */
  Object tryEscape(Object contents);

  /** Main method used to render a template. */
  Writer writeTo(Writer out);

  /** Renders an XML declaration header. If the declaration encoding is set in the template configuration, then the encoding is rendered into the declaration. */
  BaseTemplate xmlDeclaration();

  /** Renders the object provided as parameter using its Object.toString method, The contents is rendered after being escaped for XML, enforcing valid XML output. */
  BaseTemplate yield(Object obj);

  /** Renders the object provided as parameter using its Object.toString method, The contents is rendered as is, unescaped. This means that depending on what the Object.toString method call returns, you might create invalid markup. */
  BaseTemplate yieldUnescaped(Object obj);

}
