import groovy.console.ui.ConsoleSupport;

/** Use `groovy.console.ui.ConsoleSupport` to access these members. */
class ConsoleSupport {

  /** Returns the style used for entered commands. */
  Style getCommandStyle();

  /** Returns the style used for evaluated output. */
  Style getOutputStyle();

  /** Returns the style used for prompts. */
  Style getPromptStyle();

  /** Returns the shell used for script evaluation. */
  GroovyShell getShell();

}
