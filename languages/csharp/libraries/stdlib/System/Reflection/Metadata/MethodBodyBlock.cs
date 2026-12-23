using System.Reflection.Metadata;

/// <summary>Represents the method body in ECMA 335 assembly.</summary>
public class MethodBodyBlock {

  /// <summary>Gets the array of exception regions in this method body.</summary>
  /// <returns>The array of exception regions.</returns>
  public ImmutableArray<ExceptionRegion> ExceptionRegions { get; }

  /// <summary>Gets the handle to the local variables signature.</summary>
  /// <returns>The handle to the local variables signature.</returns>
  public StandaloneSignatureHandle LocalSignature { get; }

  /// <summary>Gets a value that indicates whether local variables in this method are initialized to default values of their types.</summary>
  /// <returns>`true` if local variables are initialized; otherwise, `false`.</returns>
  public bool LocalVariablesInitialized { get; }

  /// <summary>Gets the maximum number of items on the evaluation stack for this method.</summary>
  /// <returns>The maximum number of items on the evaluation stack.</returns>
  public int MaxStack { get; }

  /// <summary>Gets the size of the method body, including the header, IL, and exception regions.</summary>
  /// <returns>The size of the method body.</returns>
  public int Size { get; }

  /// <summary>Creates a new instance of the `System.Reflection.Metadata.MethodBodyBlock` class using the specified blob reader.</summary>
  /// <param name="reader">The blob reader to read the method body.</param>
  /// <exception cref="T:System.BadImageFormatException">The method body data in the specified blob reader is invalid.</exception>
  /// <returns>A new instance of the `System.Reflection.Metadata.MethodBodyBlock` class.</returns>
  public static MethodBodyBlock Create(BlobReader reader);

  /// <summary>Gets the IL bytecode of this method body as a byte array.</summary>
  /// <returns>A byte array with the IL bytecode of this method body.</returns>
  public byte[] GetILBytes();

  /// <summary>Gets the IL bytecode of this method body as an immutable array.</summary>
  /// <returns>An immutable byte array with the IL bytecode of this method body.</returns>
  public ImmutableArray<byte> GetILContent();

  /// <summary>Gets a blob reader that reads the IL bytecode of this method body.</summary>
  /// <returns>A blob reader that reads the IL bytecode of this method body.</returns>
  public BlobReader GetILReader();
}
