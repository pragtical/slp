using System.Xml.Serialization;

/// <summary>Represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnknownAttribute`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.Xml.Serialization.XmlAttributeEventArgs` that contains the event data.</param>
public class XmlAttributeEventHandler : MulticastDelegate {

  /// <summary>Call `new XmlAttributeEventHandler(object, method)`.</summary>
  public XmlAttributeEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, XmlAttributeEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, XmlAttributeEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
