using System.Text.RegularExpressions;

/// <summary>Base class for source-generated regex extensibility (and the old CompileToAssembly extensibility). It's not intended to be used by anything else.</summary>
public class RegexRunner {

  /// <summary>Determines whether the specified character matches the given character class string.</summary>
  public static bool CharInClass(char ch, string charClass);
}
