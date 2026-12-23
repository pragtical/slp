using System.Xml;

/// <summary>Provides data for the `System.Xml.XmlDocument.NodeChanged`, `System.Xml.XmlDocument.NodeChanging`, `System.Xml.XmlDocument.NodeInserted`, `System.Xml.XmlDocument.NodeInserting`, `System.Xml.XmlDocument.NodeRemoved` and `System.Xml.XmlDocument.NodeRemoving` events.</summary>
public class XmlNodeChangedEventArgs : EventArgs {

  /// <summary>Gets a value indicating what type of node change event is occurring.</summary>
  /// <returns>One of the enumeration values that describes the node change event. The `Action` value does not differentiate between when the event occurred (before or after). You can create separate event handlers to handle both instances.</returns>
  public XmlNodeChangedAction Action { get; }

  /// <summary>Gets the value of the `System.Xml.XmlNode.ParentNode` after the operation completes.</summary>
  /// <returns>The value of the `ParentNode` after the operation completes. This property returns `null` if the node is being removed. For attribute nodes, this property returns the `System.Xml.XmlAttribute.OwnerElement`.</returns>
  public XmlNode NewParent { get; }

  /// <summary>Gets the new value of the node.</summary>
  /// <returns>The new value of the node. This property returns `null` if the node is neither an attribute nor a text node, or if the node is being removed. If called in a `System.Xml.XmlDocument.NodeChanging` event, `NewValue` returns the value of the node if the change is successful. If called in a `System.Xml.XmlDocument.NodeChanged` event, `NewValue` returns the current value of the node.</returns>
  public string NewValue { get; }

  /// <summary>Gets the `System.Xml.XmlNode` that is being added, removed or changed.</summary>
  /// <returns>The `XmlNode` that is being added, removed or changed; this property never returns `null`.</returns>
  public XmlNode Node { get; }

  /// <summary>Gets the value of the `System.Xml.XmlNode.ParentNode` before the operation began.</summary>
  /// <returns>The value of the `ParentNode` before the operation began. This property returns `null` if the node did not have a parent. For attribute nodes, this property returns the `System.Xml.XmlAttribute.OwnerElement`.</returns>
  public XmlNode OldParent { get; }

  /// <summary>Gets the original value of the node.</summary>
  /// <returns>The original value of the node. This property returns `null` if the node is neither an attribute nor a text node, or if the node is being inserted. If called in a `System.Xml.XmlDocument.NodeChanging` event, `OldValue` returns the current value of the node that will be replaced if the change is successful. If called in a `System.Xml.XmlDocument.NodeChanged` event, `OldValue` returns the value of node prior to the change.</returns>
  public string OldValue { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlNodeChangedEventArgs` class.</summary>
  /// <param name="node">The `System.Xml.XmlNode` that generated the event.</param>
  /// <param name="oldParent">The old parent `System.Xml.XmlNode` of the `System.Xml.XmlNode` that generated the event.</param>
  /// <param name="newParent">The new parent `System.Xml.XmlNode` of the `System.Xml.XmlNode` that generated the event.</param>
  /// <param name="oldValue">The old value of the `System.Xml.XmlNode` that generated the event.</param>
  /// <param name="newValue">The new value of the `System.Xml.XmlNode` that generated the event.</param>
  /// <param name="action">The `System.Xml.XmlNodeChangedAction`.</param>
  public XmlNodeChangedEventArgs(XmlNode node, XmlNode oldParent, XmlNode newParent, string oldValue, string newValue, XmlNodeChangedAction action);
}
