using System.Runtime.CompilerServices;

/// <summary>Ensures that any virtual call to the method, whether it uses the base signature or derived signature of the method, executes the most derived override.</summary>
public class PreserveBaseOverridesAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.PreserveBaseOverridesAttribute` class.</summary>
  public PreserveBaseOverridesAttribute();
}
