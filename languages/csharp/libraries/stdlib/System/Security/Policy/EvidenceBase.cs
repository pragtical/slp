using System.Security.Policy;

/// <summary>Provides a base class from which all objects to be used as evidence must derive.</summary>
public class EvidenceBase {

  /// <summary>Creates a new object that is a complete copy of the current instance.</summary>
  /// <returns>A duplicate copy of this evidence object.</returns>
  public EvidenceBase Clone();
}
