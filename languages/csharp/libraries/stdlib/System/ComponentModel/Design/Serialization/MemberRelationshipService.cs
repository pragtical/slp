using System.ComponentModel.Design.Serialization;

/// <summary>Provides the base class for relating one member to another.</summary>
public class MemberRelationshipService {

  /// <summary>Establishes a relationship between a source and target object.</summary>
  /// <param name="source">The source relationship. This is the left-hand side of a relationship assignment.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` is empty, or the relationship is not supported by the service.</exception>
  /// <returns>The current relationship associated with `source`, or `System.ComponentModel.Design.Serialization.MemberRelationship.Empty` if there is no relationship.</returns>
  public MemberRelationship Item { get; set; }

  /// <summary>Establishes a relationship between a source and target object.</summary>
  /// <param name="sourceOwner">The owner of a source relationship.</param>
  /// <param name="sourceMember">The member of a source relationship.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceOwner` or `sourceMember` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceOwner` or `sourceMember` is empty, or the relationship is not supported by the service.</exception>
  /// <returns>A `System.ComponentModel.Design.Serialization.MemberRelationship` structure encapsulating the relationship between a source and target object, or `null` if there is no relationship.</returns>
  public MemberRelationship Item { get; set; }

  /// <summary>Gets a value indicating whether the given relationship is supported.</summary>
  /// <param name="source">The source relationship.</param>
  /// <param name="relationship">The relationship to set into the source.</param>
  /// <returns>`true` if a relationship between the given two objects is supported; otherwise, `false`.</returns>
  public bool SupportsRelationship(MemberRelationship source, MemberRelationship relationship);
}
