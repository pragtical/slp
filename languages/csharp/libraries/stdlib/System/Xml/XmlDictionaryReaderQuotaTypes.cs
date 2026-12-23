using System.Xml;

/// <summary>Enumerates the configurable quota values for XmlDictionaryReaders.</summary>
public enum XmlDictionaryReaderQuotaTypes {

  /// <summary>Specifies the maximum nested node depth.</summary>
  MaxDepth,

  /// <summary>Specifies the maximum string length returned by the reader.</summary>
  MaxStringContentLength,

  /// <summary>Specifies the maximum allowed array length.</summary>
  MaxArrayLength,

  /// <summary>Specifies the maximum allowed bytes returned for each read.</summary>
  MaxBytesPerRead,

  /// <summary>Specifies the maximum characters allowed in a table name.</summary>
  MaxNameTableCharCount,
}
