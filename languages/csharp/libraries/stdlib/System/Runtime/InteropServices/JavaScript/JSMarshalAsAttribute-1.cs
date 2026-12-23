using System.Runtime.InteropServices.JavaScript;

/// <summary>Specifies the JavaScript type associated with a managed argument or return value. The JSImport generator will use this information to marshal data between the JavaScript and managed environments.</summary>
public class JSMarshalAsAttribute<T> : Attribute {

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.JavaScript.JSMarshalAsAttribute` configured by generic parameters of `System.Runtime.InteropServices.JavaScript.JSType`.</summary>
  public JSMarshalAsAttribute();
}
