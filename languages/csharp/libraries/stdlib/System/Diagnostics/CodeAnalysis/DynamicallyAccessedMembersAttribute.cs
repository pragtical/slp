using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that certain members on a specified `System.Type` are accessed dynamically, for example, through `System.Reflection`.</summary>
public class DynamicallyAccessedMembersAttribute : Attribute {

  /// <summary>Gets the `System.Diagnostics.CodeAnalysis.DynamicallyAccessedMemberTypes` that specifies the type of dynamically accessed members.</summary>
  public DynamicallyAccessedMemberTypes MemberTypes { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DynamicallyAccessedMembersAttribute` class with the specified member types.</summary>
  /// <param name="memberTypes">The types of the dynamically accessed members.</param>
  public DynamicallyAccessedMembersAttribute(DynamicallyAccessedMemberTypes memberTypes);
}
