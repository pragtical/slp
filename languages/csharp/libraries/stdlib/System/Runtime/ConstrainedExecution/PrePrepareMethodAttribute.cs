using System.Runtime.ConstrainedExecution;

/// <summary>Instructs the native image generation service to prepare a method for inclusion in a constrained execution region (CER).</summary>
public class PrePrepareMethodAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.ConstrainedExecution.PrePrepareMethodAttribute` class.</summary>
  public PrePrepareMethodAttribute();
}
