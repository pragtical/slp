import groovy.text.markup.TemplateResolver;

/** Use `groovy.text.markup.TemplateResolver` to access these members. */
class TemplateResolver {

  /** This method is called once the template engine is initialized, providing the resolver with the template engine configuration and its template class loader. */
  void configure(ClassLoader templateClassLoader, TemplateConfiguration configuration);

  /** Resolvers must implement this method in order to resolve a template, given a template path. They must return a valid URL or an IOException. */
  URL resolveTemplate(String templatePath);

}
