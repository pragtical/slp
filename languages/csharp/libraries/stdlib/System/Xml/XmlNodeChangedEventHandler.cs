using System.Xml;

/// <summary>Represents the method that handles `System.Xml.XmlDocument.NodeChanged`, `System.Xml.XmlDocument.NodeChanging`, `System.Xml.XmlDocument.NodeInserted`, `System.Xml.XmlDocument.NodeInserting`, `System.Xml.XmlDocument.NodeRemoved` and `System.Xml.XmlDocument.NodeRemoving` events.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.Xml.XmlNodeChangedEventArgs` containing the event data.</param>
public class XmlNodeChangedEventHandler : MulticastDelegate {

  /// <summary>Call `new XmlNodeChangedEventHandler(object, method)`.</summary>
  public XmlNodeChangedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, XmlNodeChangedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, XmlNodeChangedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
