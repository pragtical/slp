using Microsoft.VisualBasic.CompilerServices;

/// <summary>The Visual Basic compiler uses this class during static local initialization; it is not meant to be called directly from your code. An exception of this type is thrown if a static local variable fails to initialize.</summary>
public class IncompleteInitialization : Exception {

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.CompilerServices.IncompleteInitialization` class.</summary>
  public IncompleteInitialization();
}
