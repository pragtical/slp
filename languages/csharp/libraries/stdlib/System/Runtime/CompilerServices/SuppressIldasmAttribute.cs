using System.Runtime.CompilerServices;

/// <summary>Prevents the Ildasm.exe (IL Disassembler) from disassembling an assembly. This class cannot be inherited.</summary>
public class SuppressIldasmAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.SuppressIldasmAttribute` class.</summary>
  public SuppressIldasmAttribute();
}
