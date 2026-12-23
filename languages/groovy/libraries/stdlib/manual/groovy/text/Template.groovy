import groovy.text.Template;

/** Use `groovy.text.Template` to access these members. */
class Template {

  /** Creates a writable view of this template using an empty binding. */
  Writable make();

  /** Creates a writable view of this template using the supplied binding. */
  Writable make(Map binding);

}
