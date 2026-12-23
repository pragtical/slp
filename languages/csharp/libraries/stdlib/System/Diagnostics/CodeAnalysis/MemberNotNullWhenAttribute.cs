using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that the method or property will ensure that the listed field and property members have non-null values when returning with the specified return value condition.</summary>
public class MemberNotNullWhenAttribute : Attribute {

  /// <summary>Gets field or property member names.</summary>
  public string[] Members { get; }

  /// <summary>Gets the return value condition.</summary>
  public bool ReturnValue { get; }

  /// <summary>Initializes the attribute with the specified return value condition and a field or property member.</summary>
  /// <param name="returnValue">The return value condition. If the method returns this value, the associated parameter will not be `null`.</param>
  /// <param name="member">The field or property member that is promised to be non-null.</param>
  public MemberNotNullWhenAttribute(bool returnValue, string member);

  /// <summary>Initializes the attribute with the specified return value condition and list of field and property members.</summary>
  /// <param name="returnValue">The return value condition. If the method returns this value, the associated parameter will not be `null`.</param>
  /// <param name="members">The list of field and property members that are promised to be non-null.</param>
  public MemberNotNullWhenAttribute(bool returnValue, params string[] members);
}
