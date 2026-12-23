using Microsoft.VisualBasic.CompilerServices;

/// <summary>The Visual Basic compiler uses this class internally when initializing static local members; it is not meant to be called directly from your code.</summary>
public class StaticLocalInitFlag {

  /// <summary>Returns the state of the static local member's initialization flag (initialized or not).</summary>
  public short State;

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.CompilerServices.StaticLocalInitFlag` class.</summary>
  public StaticLocalInitFlag();
}
