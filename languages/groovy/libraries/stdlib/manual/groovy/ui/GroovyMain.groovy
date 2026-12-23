import groovy.ui.GroovyMain;

/** Use `groovy.ui.GroovyMain` to access these members. */
class GroovyMain {

  /** Builds a configuration script that applies the supplied transformations. */
  static String buildConfigScriptText(List<String> transforms);

  /** Get the text of the Groovy script at the given location. If the location is a file path and it does not exist as given, then GroovyMain.huntForTheScriptFile is called to try with some Groovy extensions appended. This method is not used to process scripts and is retained for backward compatibility. If you want to modify how GroovyMain processes scripts then use GroovyMain.getScriptSource. */
  @Deprecatedpublic String getText(String uriOrFilename);

  /** Hunt for the script file by calling searchForGroovyScriptFile(String). */
  File huntForTheScriptFile(String input);

  /** Main CLI interface. */
  static void main(String[] args);

  /** Evaluates configuration scripts against the supplied compiler configuration. */
  static void processConfigScripts(List<String> scripts, CompilerConfiguration conf);

  /** Evaluates inline configuration script text against the supplied compiler configuration. */
  static void processConfigScriptText(String scriptText, CompilerConfiguration conf);

  /** Search for the script file, doesn't bother if it is named precisely. Tries in this order: - actual supplied name - name.groovy - name.gvy - name.gy - name.gsh */
  static File searchForGroovyScriptFile(String input);

  /** Returns the CLI version lines. */
  String[] getVersion();

}
