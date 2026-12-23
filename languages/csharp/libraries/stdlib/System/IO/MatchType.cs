using System.IO;

/// <summary>Specifies the type of wildcard matching to use.</summary>
public enum MatchType {

  /// <summary>Matches using '*' and '?' wildcards. `*` matches from zero to any amount of characters. `?` matches exactly one character. `*.*` matches any name with a period in it (with `System.IO.MatchType.Win32`, this would match all items).</summary>
  Simple,

  /// <summary>Match using Win32 DOS style matching semantics. '*', '?', '&lt;', '&gt;', and '"' are all considered wildcards. Matches in a traditional DOS `/` Windows command prompt way. `*.*` matches all files. `?` matches collapse to periods. `file.??t` will match `file.t`, `file.at`, and `file.txt`.</summary>
  Win32,
}
