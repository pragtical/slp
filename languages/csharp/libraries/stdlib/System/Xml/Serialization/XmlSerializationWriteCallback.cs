using System.Xml.Serialization;

/// <summary>Delegate that is used by the `System.Xml.Serialization.XmlSerializer` class for serialization of types from SOAP-encoded, non-root XML data.</summary>
/// <param name="o">The object being serialized.</param>
public class XmlSerializationWriteCallback : MulticastDelegate {

  /// <summary>Call `new XmlSerializationWriteCallback(object, method)`.</summary>
  public XmlSerializationWriteCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(o)`.</summary>
  public void Invoke(object o);

  /// <summary>Call `BeginInvoke(o, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object o, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
