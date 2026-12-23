using System.Runtime.InteropServices;

/// <summary>Attribute required by any type that is returned by `System.Runtime.InteropServices.IDynamicInterfaceCastable.GetInterfaceImplementation(System.RuntimeTypeHandle)`.</summary>
public class DynamicInterfaceCastableImplementationAttribute : Attribute {

  /// <summary>Instance constructor.</summary>
  public DynamicInterfaceCastableImplementationAttribute();
}
