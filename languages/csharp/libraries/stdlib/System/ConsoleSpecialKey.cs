using System;

/// <summary>Specifies combinations of modifier and console keys that can interrupt the current process.</summary>
public enum ConsoleSpecialKey {

  /// <summary>The `System.ConsoleModifiers.Control` modifier key plus the `System.ConsoleKey.C` console key.</summary>
  ControlC,

  /// <summary>The `System.ConsoleModifiers.Control` modifier key plus the BREAK console key.</summary>
  ControlBreak,
}
