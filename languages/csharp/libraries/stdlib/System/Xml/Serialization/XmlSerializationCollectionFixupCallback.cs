using System.Xml.Serialization;

/// <summary>Delegate used by the `System.Xml.Serialization.XmlSerializer` class for deserialization of SOAP-encoded XML data types that map to collections or enumerations.</summary>
/// <param name="collection">The collection into which the collection items array is copied.</param>
/// <param name="collectionItems">An array of items to be copied into the `object collection`.</param>
public class XmlSerializationCollectionFixupCallback : MulticastDelegate {

  /// <summary>Call `new XmlSerializationCollectionFixupCallback(object, method)`.</summary>
  public XmlSerializationCollectionFixupCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(collection, collectionItems)`.</summary>
  public void Invoke(object collection, object collectionItems);

  /// <summary>Call `BeginInvoke(collection, collectionItems, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object collection, object collectionItems, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
