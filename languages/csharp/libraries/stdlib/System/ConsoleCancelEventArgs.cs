using System;

/// <summary>Provides data for the `System.Console.CancelKeyPress` event. This class cannot be inherited.</summary>
public class ConsoleCancelEventArgs : EventArgs {

  /// <summary>Gets or sets a value that indicates whether simultaneously pressing the `System.ConsoleModifiers.Control` modifier key and the `System.ConsoleKey.C` console key (Ctrl+C) or the Ctrl+Break keys terminates the current process. The default is `false`, which terminates the current process.</summary>
  /// <returns>`true` if the current process should resume when the event handler concludes; `false` if the current process should terminate. The default value is `false`; the current process terminates when the event handler returns. If `true`, the current process continues.</returns>
  public bool Cancel { get; set; }

  /// <summary>Gets the combination of modifier and console keys that interrupted the current process.</summary>
  /// <returns>One of the enumeration values that specifies the key combination that interrupted the current process. There is no default value.</returns>
  public ConsoleSpecialKey SpecialKey { get; }
}
