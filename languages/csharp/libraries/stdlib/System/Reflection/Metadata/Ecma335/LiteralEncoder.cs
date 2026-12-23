using System.Reflection.Metadata.Ecma335;

/// <summary>Provides methods for encoding literals.</summary>
public struct LiteralEncoder {

  /// <summary>Access the `BlobBuilder` property `LiteralEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new LiteralEncoder(builder)`.</summary>
  /// <param name="builder">Creates a new instance of the `System.Reflection.Metadata.Ecma335.LiteralEncoder` class with the specified blob builder.</param>
  public LiteralEncoder(BlobBuilder builder);

  /// <summary>Returns the encoder used to encode the literal value.</summary>
  /// <returns>The encoder of the literal value.</returns>
  public ScalarEncoder Scalar();

  /// <summary>Encodes the type and the value of a literal using the specified delegates.</summary>
  /// <param name="type">A delegate used to encode the type of the literal. Called first by this method.</param>
  /// <param name="scalar">A delegate used to encode the value of the literal. Called second by this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `scalar` is `null`.</exception>
  public void TaggedScalar(Action<CustomAttributeElementTypeEncoder> type, Action<ScalarEncoder> scalar);

  /// <summary>Returns a pair of encoders that must be used to encode the type and value of a literal in the order they appear in the parameter list.</summary>
  /// <param name="type">When this method returns, a custom attribute element type encoder used to encode the type of the literal.</param>
  /// <param name="scalar">When this method returns, a scalar encoded used to encode the value of the literal.</param>
  public void TaggedScalar(out CustomAttributeElementTypeEncoder type, out ScalarEncoder scalar);

  /// <summary>Encodes the type and the items of a vector literal using the specified delegates.</summary>
  /// <param name="arrayType">A delegate used to encode the type of the vector. Called first by this method.</param>
  /// <param name="vector">A delegate used to encode the items of the vector. Called second by this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`arrayType` or `vector` is `null`.</exception>
  public void TaggedVector(Action<CustomAttributeArrayTypeEncoder> arrayType, Action<VectorEncoder> vector);

  /// <summary>Returns a pair of encoders that must be used to encode the type and the items of a vector literal in the order they appear in the parameter list.</summary>
  /// <param name="arrayType">When this method returns, a custom attribute array type encoder used to encode the type of the vector.</param>
  /// <param name="vector">When this method returns, a vector encoder used to encode the items of the vector.</param>
  public void TaggedVector(out CustomAttributeArrayTypeEncoder arrayType, out VectorEncoder vector);

  /// <summary>Gets a vector encoder used to encode the items of a vector.</summary>
  /// <returns>A vector encoder used to encode the items of a vector.</returns>
  public VectorEncoder Vector();
}
