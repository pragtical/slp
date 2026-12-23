using Microsoft.VisualBasic;

/// <summary>This attribute supports `My.Forms` and `My.WebServices` in Visual Basic.</summary>
public class MyGroupCollectionAttribute : Attribute {

  /// <summary>This property supports `My` in Visual Basic.</summary>
  /// <returns>Specifies the method in the class that creates the type's instances.</returns>
  public string CreateMethod { get; }

  /// <summary>This property supports `My` in Visual Basic.</summary>
  /// <returns>Specifies the name of the property that returns the default instance of the class.</returns>
  public string DefaultInstanceAlias { get; }

  /// <summary>This property supports `My` in Visual Basic.</summary>
  /// <returns>Specifies the method in the class that disposes of the type's instances.</returns>
  public string DisposeMethod { get; }

  /// <summary>This property supports `My` in Visual Basic.</summary>
  /// <returns>Specifies the name of the type for which the compiler generates accessor properties.</returns>
  public string MyGroupName { get; }

  /// <summary>This attribute supports `My.Forms` and `My.WebServices` in Visual Basic.</summary>
  /// <param name="typeToCollect">`String`. Initializes the `Microsoft.VisualBasic.MyGroupCollectionAttribute.MyGroupName` property. The compiler generates accessor properties for classes that derive from this type.</param>
  /// <param name="createInstanceMethodName">`String`. Initializes the `Microsoft.VisualBasic.MyGroupCollectionAttribute.CreateMethod` property. Specifies the method in the class that creates the type's instances.</param>
  /// <param name="disposeInstanceMethodName">`String`. Initializes the `Microsoft.VisualBasic.MyGroupCollectionAttribute.DisposeMethod` property. Specifies the method in the class that disposes of the type's instances.</param>
  /// <param name="defaultInstanceAlias">`String`. Initializes the `Microsoft.VisualBasic.MyGroupCollectionAttribute.DefaultInstanceAlias` property. Specifies the name of the property that returns the default instance of the class.</param>
  public MyGroupCollectionAttribute(string typeToCollect, string createInstanceMethodName, string disposeInstanceMethodName, string defaultInstanceAlias);
}
