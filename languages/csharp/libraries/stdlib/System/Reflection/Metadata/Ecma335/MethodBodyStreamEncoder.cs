using System.Reflection.Metadata.Ecma335;

/// <summary>Provides an encoder for a method body stream.</summary>
public struct MethodBodyStreamEncoder {

  /// <summary>Access the `BlobBuilder` property `MethodBodyStreamEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new MethodBodyStreamEncoder(builder)`.</summary>
  public MethodBodyStreamEncoder(BlobBuilder builder);

  /// <summary>Encodes a method body and adds it to the method body stream, using the provided code size, maximum stack size, number of exception regions, local variables' signature handle, method body attributes and allowing to indicate whether the exception regions should be encoded in small format or not.</summary>
  /// <param name="codeSize">The number of bytes to be reserved for instructions.</param>
  /// <param name="maxStack">The maximum stack size.</param>
  /// <param name="exceptionRegionCount">The number of exception regions.</param>
  /// <param name="hasSmallExceptionRegions">`true` if the exception regions should be encoded in small format; `false` otherwise.</param>
  /// <param name="localVariablesSignature">The local variables' signature handle.</param>
  /// <param name="attributes">The method body attributes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`codeSize`, `exceptionRegionCount`, or `maxStack` is out of the allowed range.</exception>
  /// <returns>The offset of the encoded body within the method body stream.</returns>
  public MethodBody AddMethodBody(int codeSize, int maxStack, int exceptionRegionCount, bool hasSmallExceptionRegions, StandaloneSignatureHandle localVariablesSignature, MethodBodyAttributes attributes);

  /// <summary>Encodes a method body and adds it to the method body stream, using the provided code size, maximum stack size, number of exception regions, local variables' signature handle, method body attributes, allowing to indicate whether the exception regions should be encoded in small format or not, and allowing to indicate whether the method should allocate from the dynamic local memory pool or not.</summary>
  /// <param name="codeSize">The number of bytes to be reserved for instructions.</param>
  /// <param name="maxStack">The maximum stack size.</param>
  /// <param name="exceptionRegionCount">The number of exception regions.</param>
  /// <param name="hasSmallExceptionRegions">`true` if the exception regions should be encoded in small format; `false` otherwise.</param>
  /// <param name="localVariablesSignature">The local variables' signature handle.</param>
  /// <param name="attributes">The method body attributes.</param>
  /// <param name="hasDynamicStackAllocation">`true` if the method allocates from the dynamic local memory pool (the `localloc` instruction); `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`codeSize`, `exceptionRegionCount`, or `maxStack` is out of the allowed range.</exception>
  /// <returns>The offset of the encoded body within the method body stream.</returns>
  public MethodBody AddMethodBody(int codeSize, int maxStack = 8, int exceptionRegionCount = 0, bool hasSmallExceptionRegions = true, StandaloneSignatureHandle localVariablesSignature = default, MethodBodyAttributes attributes = 1, bool hasDynamicStackAllocation = false);

  /// <summary>Encodes a method body and adds it to the method body stream.</summary>
  /// <param name="instructionEncoder">The instruction encoder.</param>
  /// <param name="maxStack">The maximum stack size.</param>
  /// <param name="localVariablesSignature">The local variables' signature handle.</param>
  /// <param name="attributes">The method body attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`instructionEncoder` has default value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxStack` is out of range [0, `System.UInt16.MaxValue`].</exception>
  /// <exception cref="T:System.InvalidOperationException">A label targeted by a branch in the instruction stream has not been marked, or the distance between a branch instruction and the target label doesn't fit the size of the instruction operand.</exception>
  /// <returns>The offset of the encoded body within the method body stream.</returns>
  public int AddMethodBody(InstructionEncoder instructionEncoder, int maxStack, StandaloneSignatureHandle localVariablesSignature, MethodBodyAttributes attributes);

  /// <summary>Encodes a method body and adds it to the method body stream, using the provided instruction encoder, maximum stack size, local variables' signature handle, method body attributes, and allowing to indicate whether the method should allocate from the dynamic local memory pool or not.</summary>
  /// <param name="instructionEncoder">The instruction encoder.</param>
  /// <param name="maxStack">The maximum stack size.</param>
  /// <param name="localVariablesSignature">The local variables' signature handle.</param>
  /// <param name="attributes">The method body attributes.</param>
  /// <param name="hasDynamicStackAllocation">`true` if the method allocates from the dynamic local memory pool (the IL contains the `localloc` instruction); `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentNullException">`instructionEncoder` has default value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxStack` is out of range [0, `System.UInt16.MaxValue`].</exception>
  /// <exception cref="T:System.InvalidOperationException">A label targeted by a branch in the instruction stream has not been marked, or the distance between a branch instruction and the target label doesn't fit the size of the instruction operand.</exception>
  /// <returns>The offset of the encoded body within the method body stream.</returns>
  public int AddMethodBody(InstructionEncoder instructionEncoder, int maxStack = 8, StandaloneSignatureHandle localVariablesSignature = default, MethodBodyAttributes attributes = 1, bool hasDynamicStackAllocation = false);

  /// <summary>Describes a method body. This class is meant to used along with the `System.Reflection.Metadata.Ecma335.MethodBodyStreamEncoder` class.</summary>
  public struct MethodBody {

    /// <summary>Gets an encoder object that can be used to encode exception regions to the method body.</summary>
    /// <returns>An exception region encoder instance.</returns>
    public ExceptionRegionEncoder ExceptionRegions { get; }

    /// <summary>Gets a blob reserved for instructions.</summary>
    /// <returns>A blob reserved for instructions.</returns>
    public Blob Instructions { get; }

    /// <summary>Gets the offset of the encoded method body in the method body stream.</summary>
    /// <returns>The offset of the encoded method body in the method body stream.</returns>
    public int Offset { get; }
  }
}
