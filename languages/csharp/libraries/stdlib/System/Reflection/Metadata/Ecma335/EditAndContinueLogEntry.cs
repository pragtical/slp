using System.Reflection.Metadata.Ecma335;

/// <summary>Use `EditAndContinueLogEntry` from `System.Reflection.Metadata.Ecma335.EditAndContinueLogEntry`.</summary>
public struct EditAndContinueLogEntry {

  /// <summary>Access the `EntityHandle` property `EditAndContinueLogEntry.Handle`.</summary>
  public EntityHandle Handle { get; }

  /// <summary>Access the `EditAndContinueOperation` property `EditAndContinueLogEntry.Operation`.</summary>
  public EditAndContinueOperation Operation { get; }

  /// <summary>Call `new EditAndContinueLogEntry(handle, operation)`.</summary>
  public EditAndContinueLogEntry(EntityHandle handle, EditAndContinueOperation operation);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(EditAndContinueLogEntry other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
