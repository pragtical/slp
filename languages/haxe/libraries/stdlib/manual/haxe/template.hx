import haxe.Template;

/** Template provides a basic templating mechanism to replace values in a source String, and to have some basic logic. */
class Template {

  /** Global replacements which are used across all Template instances. This has lower priority than the context argument of execute(). */
  static var globals: Dynamic = { }

  /** Creates a new Template instance from str. */
  function new(str:String): Void

  /** Executes this Template, taking into account context for replacements and macros for callback functions. */
  function execute(context:Dynamic, ?macros:Dynamic): String

}
