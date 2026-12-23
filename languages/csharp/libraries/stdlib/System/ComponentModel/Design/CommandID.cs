using System.ComponentModel.Design;

/// <summary>Represents a unique command identifier that consists of a numeric command ID and a GUID menu group identifier.</summary>
public class CommandID {

  /// <summary>Gets the GUID of the menu group that the menu command identified by this `System.ComponentModel.Design.CommandID` belongs to.</summary>
  /// <returns>The GUID of the command group for this command.</returns>
  public Guid Guid { get; }

  /// <summary>Gets the numeric command ID.</summary>
  /// <returns>The command ID number.</returns>
  public int ID { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CommandID` class using the specified menu group GUID and command ID number.</summary>
  /// <param name="menuGroup">The GUID of the group that this menu command belongs to.</param>
  /// <param name="commandID">The numeric identifier of this menu command.</param>
  public CommandID(Guid menuGroup, int commandID);

  /// <summary>Determines whether two `System.ComponentModel.Design.CommandID` instances are equal.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the specified object is equivalent to this one; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for a particular type.</summary>
  /// <returns>A hash code for the current `System.Object`.</returns>
  public int GetHashCode();

  /// <summary>Returns a `System.String` that represents the current object.</summary>
  /// <returns>A string that contains the command ID information, both the GUID and integer identifier.</returns>
  public string ToString();
}
