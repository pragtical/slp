using System.ComponentModel.Design.Serialization;

/// <summary>Represents a single relationship between an object and a member.</summary>
public struct MemberRelationship {

  /// <summary>Represents the empty member relationship. This field is read-only.</summary>
  public static MemberRelationship Empty;

  /// <summary>Gets a value indicating whether this relationship is equal to the `System.ComponentModel.Design.Serialization.MemberRelationship.Empty` relationship.</summary>
  /// <returns>`true` if this relationship is equal to the `System.ComponentModel.Design.Serialization.MemberRelationship.Empty` relationship; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the related member.</summary>
  /// <returns>The member that is passed in to the `System.ComponentModel.Design.Serialization.MemberRelationship.#ctor(System.Object,System.ComponentModel.MemberDescriptor)`.</returns>
  public MemberDescriptor Member { get; }

  /// <summary>Gets the owning object.</summary>
  /// <returns>The owning object that is passed in to the `System.ComponentModel.Design.Serialization.MemberRelationship.#ctor(System.Object,System.ComponentModel.MemberDescriptor)`.</returns>
  public object Owner { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.MemberRelationship` class.</summary>
  /// <param name="owner">The object that owns `member`.</param>
  /// <param name="member">The member which is to be related to `owner`.</param>
  /// <exception cref="T:System.ArgumentNullException">`owner` or `member` is `null`.</exception>
  public MemberRelationship(object owner, MemberDescriptor member);

  /// <summary>Determines whether this instance is equal to the specified `System.ComponentModel.Design.Serialization.MemberRelationship` instance.</summary>
  /// <param name="other">The `System.ComponentModel.Design.Serialization.MemberRelationship` to compare with the current `System.ComponentModel.Design.Serialization.MemberRelationship`.</param>
  /// <returns>`true` if the specified `System.ComponentModel.Design.Serialization.MemberRelationship` is equal to the current `System.ComponentModel.Design.Serialization.MemberRelationship`; otherwise, `false`.</returns>
  public bool Equals(MemberRelationship other);

  /// <summary>Determines whether this instance is equal to the specified object representing a `System.ComponentModel.Design.Serialization.MemberRelationship` instance.</summary>
  /// <param name="obj">The `System.ComponentModel.Design.Serialization.MemberRelationship` to compare with the current `System.ComponentModel.Design.Serialization.MemberRelationship`.</param>
  /// <returns>`true` if the specified object is a `System.ComponentModel.Design.Serialization.MemberRelationship` instance and is equal to the current `System.ComponentModel.Design.Serialization.MemberRelationship`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.Design.Serialization.MemberRelationship`.</returns>
  public int GetHashCode();
}
