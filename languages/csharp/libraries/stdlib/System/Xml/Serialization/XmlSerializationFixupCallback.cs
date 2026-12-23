using System.Xml.Serialization;

/// <summary>Delegate used by the `System.Xml.Serialization.XmlSerializer` class for deserialization of SOAP-encoded XML data.</summary>
/// <param name="fixup">An instance of the `System.Xml.Serialization.XmlSerializationReader.Fixup` class that contains the object to be fixed and the array of string identifiers for the items to fill in.</param>
public class XmlSerializationFixupCallback : MulticastDelegate {

  /// <summary>Call `new XmlSerializationFixupCallback(object, method)`.</summary>
  public XmlSerializationFixupCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(fixup)`.</summary>
  public void Invoke(object fixup);

  /// <summary>Call `BeginInvoke(fixup, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object fixup, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
