using System.Security;

/// <summary>Marks modules containing unverifiable code. This class cannot be inherited.</summary>
public class UnverifiableCodeAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Security.UnverifiableCodeAttribute` class.</summary>
  public UnverifiableCodeAttribute();
}
