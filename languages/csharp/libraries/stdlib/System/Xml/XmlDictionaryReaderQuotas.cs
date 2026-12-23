using System.Xml;

/// <summary>Contains configurable quota values for XmlDictionaryReaders.</summary>
public class XmlDictionaryReaderQuotas {

  /// <summary>Gets an instance of this class with all properties set to maximum values.</summary>
  /// <returns>An instance of `System.Xml.XmlDictionaryReaderQuotas` with properties set to `System.Int32.MaxValue`.</returns>
  public static XmlDictionaryReaderQuotas Max { get; }

  /// <summary>Gets or sets the maximum allowed array length.</summary>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value, but quota values are read-only for this instance.</exception>
  /// <exception cref="T:System.ArgumentException">Trying to `set` the value to less than zero.</exception>
  /// <returns>The maximum allowed array length. The default is 16384.</returns>
  public int MaxArrayLength { get; set; }

  /// <summary>Gets or sets the maximum allowed bytes returned for each read.</summary>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value, but quota values are read-only for this instance.</exception>
  /// <exception cref="T:System.ArgumentException">Trying to `set` the value to less than zero.</exception>
  /// <returns>The maximum allowed bytes returned for each read. The default is 4096.</returns>
  public int MaxBytesPerRead { get; set; }

  /// <summary>Gets or sets the maximum nested node depth.</summary>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value and quota values are read-only for this instance.</exception>
  /// <exception cref="T:System.ArgumentException">Trying to `set` the value is less than zero.</exception>
  /// <returns>The maximum nested node depth. The default is 32.</returns>
  public int MaxDepth { get; set; }

  /// <summary>Gets or sets the maximum characters allowed in a table name.</summary>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value, but quota values are read-only for this instance.</exception>
  /// <exception cref="T:System.ArgumentException">Trying to `set` the value to less than zero.</exception>
  /// <returns>The maximum characters allowed in a table name. The default is 16384.</returns>
  public int MaxNameTableCharCount { get; set; }

  /// <summary>Gets or sets the maximum string length returned by the reader.</summary>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value, but quota values are read-only for this instance.</exception>
  /// <exception cref="T:System.ArgumentException">Trying to `set` the value to less than zero.</exception>
  /// <returns>The maximum string length returned by the reader. The default is 8192.</returns>
  public int MaxStringContentLength { get; set; }

  /// <summary>Gets the modified quotas for the `System.Xml.XmlDictionaryReaderQuotas`.</summary>
  /// <returns>The modified quotas for the `System.Xml.XmlDictionaryReaderQuotas`.</returns>
  public XmlDictionaryReaderQuotaTypes ModifiedQuotas { get; }

  /// <summary>Creates a new instance of this class.</summary>
  public XmlDictionaryReaderQuotas();

  /// <summary>Sets the properties on a passed-in quotas instance, based on the values in this instance.</summary>
  /// <param name="quotas">The `System.Xml.XmlDictionaryReaderQuotas` instance to which to copy values.</param>
  /// <exception cref="T:System.InvalidOperationException">Trying to `set` the value, but quota values are read-only for the passed in instance.</exception>
  /// <exception cref="T:System.ArgumentNullException">Passed in target `quotas` is `null`.</exception>
  public void CopyTo(XmlDictionaryReaderQuotas quotas);
}
