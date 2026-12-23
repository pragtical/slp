using System.Security.AccessControl;

/// <summary>Represents an Access Control Entry (ACE) that contains a qualifier. The qualifier, represented by an `System.Security.AccessControl.AceQualifier` object, specifies whether the ACE allows access, denies access, causes system audits, or causes system alarms. The `System.Security.AccessControl.QualifiedAce` class is the abstract base class for the `System.Security.AccessControl.CommonAce` and `System.Security.AccessControl.ObjectAce` classes.</summary>
public class QualifiedAce : KnownAce {

  /// <summary>Gets a value that specifies whether the ACE allows access, denies access, causes system audits, or causes system alarms.</summary>
  /// <returns>A value that specifies whether the ACE allows access, denies access, causes system audits, or causes system alarms.</returns>
  public AceQualifier AceQualifier { get; }

  /// <summary>Specifies whether this `System.Security.AccessControl.QualifiedAce` object contains callback data.</summary>
  /// <returns>`true` if this `System.Security.AccessControl.QualifiedAce` object contains callback data; otherwise, false.</returns>
  public bool IsCallback { get; }

  /// <summary>Gets the length of the opaque callback data associated with this `System.Security.AccessControl.QualifiedAce` object. This property is valid only for callback Access Control Entries (ACEs).</summary>
  /// <returns>The length of the opaque callback data.</returns>
  public int OpaqueLength { get; }

  /// <summary>Returns the opaque callback data associated with this `System.Security.AccessControl.QualifiedAce` object.</summary>
  /// <returns>An array of byte values that represents the opaque callback data associated with this `System.Security.AccessControl.QualifiedAce` object.</returns>
  public byte[] GetOpaque();

  /// <summary>Sets the opaque callback data associated with this `System.Security.AccessControl.QualifiedAce` object.</summary>
  /// <param name="opaque">An array of byte values that represents the opaque callback data for this `System.Security.AccessControl.QualifiedAce` object.</param>
  public void SetOpaque(byte[] opaque);
}
