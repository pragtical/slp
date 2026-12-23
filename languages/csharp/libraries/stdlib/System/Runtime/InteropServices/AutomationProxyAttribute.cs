using System.Runtime.InteropServices;

/// <summary>Specifies whether the type should be marshaled using the Automation marshaler or a custom proxy and stub.</summary>
public class AutomationProxyAttribute : Attribute {

  /// <summary>Gets a value indicating the type of marshaler to use.</summary>
  /// <returns>`true` if the class should be marshaled using the Automation Marshaler; `false` if a proxy stub marshaler should be used.</returns>
  public bool Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.AutomationProxyAttribute` class.</summary>
  /// <param name="val">`true` if the class should be marshaled using the Automation Marshaler; `false` if a proxy stub marshaler should be used.</param>
  public AutomationProxyAttribute(bool val);
}
