using System.Xml.XPath;

/// <summary>Represents an item in the XQuery 1.0 and XPath 2.0 Data Model.</summary>
public class XPathItem {

  /// <summary>When overridden in a derived class, gets a value indicating whether the item represents an XPath node or an atomic value.</summary>
  /// <returns>`true` if the item represents an XPath node; `false` if the item represents an atomic value.</returns>
  public bool IsNode { get; }

  /// <summary>When overridden in a derived class, gets the current item as a boxed object of the most appropriate .NET type according to its schema type.</summary>
  /// <returns>The current item as a boxed object of the most appropriate .NET type.</returns>
  public object TypedValue { get; }

  /// <summary>When overridden in a derived class, gets the `string` value of the item.</summary>
  /// <returns>The `string` value of the item.</returns>
  public string Value { get; }

  /// <summary>When overridden in a derived class, gets the item's value as a `System.Boolean`.</summary>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the `System.Boolean` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Boolean` is not valid.</exception>
  /// <returns>The item's value as a `System.Boolean`.</returns>
  public bool ValueAsBoolean { get; }

  /// <summary>When overridden in a derived class, gets the item's value as a `System.DateTime`.</summary>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the `System.DateTime` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.DateTime` is not valid.</exception>
  /// <returns>The item's value as a `System.DateTime`.</returns>
  public DateTime ValueAsDateTime { get; }

  /// <summary>When overridden in a derived class, gets the item's value as a `System.Double`.</summary>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the `System.Double` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Double` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The item's value as a `System.Double`.</returns>
  public double ValueAsDouble { get; }

  /// <summary>When overridden in a derived class, gets the item's value as an `System.Int32`.</summary>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the `System.Int32` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int32` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The item's value as an `System.Int32`.</returns>
  public int ValueAsInt { get; }

  /// <summary>When overridden in a derived class, gets the item's value as an `System.Int64`.</summary>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the `System.Int64` type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast to `System.Int64` is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The item's value as an `System.Int64`.</returns>
  public long ValueAsLong { get; }

  /// <summary>When overridden in a derived class, gets the .NET type of the item.</summary>
  /// <returns>The .NET type of the item. The default value is `System.String`.</returns>
  public Type ValueType { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.Schema.XmlSchemaType` for the item.</summary>
  /// <returns>The `System.Xml.Schema.XmlSchemaType` for the item.</returns>
  public XmlSchemaType XmlType { get; }

  /// <summary>Returns the item's value as the specified type.</summary>
  /// <param name="returnType">The type to return the item value as.</param>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the target type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The value of the item as the type requested.</returns>
  public object ValueAs(Type returnType);

  /// <summary>When overridden in a derived class, returns the item's value as the type specified using the `System.Xml.IXmlNamespaceResolver` object specified to resolve namespace prefixes.</summary>
  /// <param name="returnType">The type to return the item's value as.</param>
  /// <param name="nsResolver">The `System.Xml.IXmlNamespaceResolver` object used to resolve namespace prefixes.</param>
  /// <exception cref="T:System.FormatException">The item's value is not in the correct format for the target type.</exception>
  /// <exception cref="T:System.InvalidCastException">The attempted cast is not valid.</exception>
  /// <exception cref="T:System.OverflowException">The attempted cast resulted in an overflow.</exception>
  /// <returns>The value of the item as the type requested.</returns>
  public object ValueAs(Type returnType, IXmlNamespaceResolver nsResolver);
}
