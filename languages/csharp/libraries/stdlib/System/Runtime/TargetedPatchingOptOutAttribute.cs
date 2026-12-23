using System.Runtime;

/// <summary>Indicates that the .NET class library method to which this attribute is applied is unlikely to be affected by servicing releases, and therefore is eligible to be inlined across Native Image Generator (NGen) images.</summary>
public class TargetedPatchingOptOutAttribute : Attribute {

  /// <summary>Gets the reason why the method to which this attribute is applied is considered to be eligible for inlining across Native Image Generator (NGen) images.</summary>
  /// <returns>The reason why the method is considered to be eligible for inlining across NGen images.</returns>
  public string Reason { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.TargetedPatchingOptOutAttribute` class.</summary>
  /// <param name="reason">The reason why the method to which the `System.Runtime.TargetedPatchingOptOutAttribute` attribute is applied is considered to be eligible for inlining across Native Image Generator (NGen) images.</param>
  public TargetedPatchingOptOutAttribute(string reason);
}
