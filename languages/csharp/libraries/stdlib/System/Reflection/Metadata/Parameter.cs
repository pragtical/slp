using System.Reflection.Metadata;

/// <summary>Use `Parameter` from `System.Reflection.Metadata.Parameter`.</summary>
public struct Parameter {

  /// <summary>Access the `ParameterAttributes` property `Parameter.Attributes`.</summary>
  public ParameterAttributes Attributes { get; }

  /// <summary>Access the `StringHandle` property `Parameter.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `int` property `Parameter.SequenceNumber`.</summary>
  public int SequenceNumber { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Call `GetDefaultValue()` to obtain a `ConstantHandle` value.</summary>
  public ConstantHandle GetDefaultValue();

  /// <summary>Call `GetMarshallingDescriptor()` to obtain a `BlobHandle` value.</summary>
  public BlobHandle GetMarshallingDescriptor();
}
