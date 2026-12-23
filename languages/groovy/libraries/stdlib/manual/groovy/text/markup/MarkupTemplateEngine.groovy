import groovy.text.markup.MarkupTemplateEngine;

/** Use `groovy.text.markup.MarkupTemplateEngine` to access these members. */
class MarkupTemplateEngine {

  /** * * This method is called once the template engine is initialized, providing the resolver with the * template engine configuration and its template class loader. * */
  void configure(ClassLoader templateClassLoader, TemplateConfiguration configuration);

  /** * * Resolvers must implement this method in order to resolve a template, given a template path. They * must return a valid URL or an IOException. * */
  URL resolveTemplate(String templatePath);

  /** Compiles a template from a reader. */
  Template createTemplate(Reader reader);

  /** Compiles a template from a reader using an explicit source name. */
  Template createTemplate(Reader reader, String sourceName);

  /** Compiles a template from a resolved resource URL. */
  Template createTemplate(URL resource);

  /** Resolves and compiles a template by path. */
  Template createTemplateByPath(String templatePath);

  /** Compiles template source from a reader with explicit model type hints and a source name. */
  Template createTypeCheckedModelTemplate(Reader reader, String sourceName, Map<String, String> modelTypes);

  /** Compiles template source from a reader with explicit model type hints. */
  Template createTypeCheckedModelTemplate(Reader reader, Map<String, String> modelTypes);

  /** Compiles inline template source with explicit model type hints and a source name. */
  Template createTypeCheckedModelTemplate(String source, String sourceName, Map<String, String> modelTypes);

  /** Compiles inline template source with explicit model type hints. */
  Template createTypeCheckedModelTemplate(String source, Map<String, String> modelTypes);

  /** Compiles a template from a resolved resource URL with explicit model type hints. */
  Template createTypeCheckedModelTemplate(URL resource, Map<String, String> modelTypes);

  /** Resolves and compiles a template by path with explicit model type hints. */
  Template createTypeCheckedModelTemplateByPath(String templatePath, Map<String, String> modelTypes);

  /** Returns the Groovy compiler configuration used for generated template classes. */
  CompilerConfiguration getCompilerConfiguration();

  /** Returns the rendering configuration used by this engine. */
  TemplateConfiguration getTemplateConfiguration();

  /** Returns the class loader used to compile generated template classes. */
  GroovyClassLoader getTemplateLoader();

  /** Indicates whether this descriptor carries an explicit locale suffix. */
  boolean hasLocale();

  /** Parses a template path into its base name, optional locale suffix, and extension. */
  static MarkupTemplateEngine.TemplateResource parse(String fullPath);

  /** Returns the resource path represented by this descriptor. */
  String toString();

  /** Returns a copy of this resource descriptor with the supplied locale suffix. */
  MarkupTemplateEngine.TemplateResource withLocale(String locale);

}
