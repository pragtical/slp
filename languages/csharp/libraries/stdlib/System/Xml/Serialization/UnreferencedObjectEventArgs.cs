using System.Xml.Serialization;

/// <summary>Provides data for the known, but unreferenced, object found in an encoded SOAP XML stream during deserialization.</summary>
public class UnreferencedObjectEventArgs : EventArgs {

  /// <summary>Gets the ID of the object.</summary>
  /// <returns>The ID of the object.</returns>
  public string UnreferencedId { get; }

  /// <summary>Gets the deserialized, but unreferenced, object.</summary>
  /// <returns>The deserialized, but unreferenced, object.</returns>
  public object UnreferencedObject { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.UnreferencedObjectEventArgs` class.</summary>
  /// <param name="o">The unreferenced object.</param>
  /// <param name="id">A unique string used to identify the unreferenced object.</param>
  public UnreferencedObjectEventArgs(object o, string id);
}
