using System.Data;

/// <summary>The exception that is thrown by the `System.Data.Common.DataAdapter` during an insert, update, or delete operation if the number of rows affected equals zero.</summary>
public class DBConcurrencyException : SystemException {

  /// <summary>Gets or sets the value of the `System.Data.DataRow` that generated the `System.Data.DBConcurrencyException`.</summary>
  /// <returns>The value of the `System.Data.DataRow`.</returns>
  public DataRow Row { get; set; }

  /// <summary>Gets the number of rows whose update failed, generating this exception.</summary>
  /// <returns>An integer containing a count of the number of rows whose update failed.</returns>
  public int RowCount { get; }

  /// <summary>Initializes a new instance of the `System.Data.DBConcurrencyException` class.</summary>
  public DBConcurrencyException();

  /// <summary>Initializes a new instance of the `System.Data.DBConcurrencyException` class.</summary>
  /// <param name="message">The text string describing the details of the exception.</param>
  public DBConcurrencyException(string message);

  /// <summary>Initializes a new instance of the `System.Data.DBConcurrencyException` class.</summary>
  /// <param name="message">The text string describing the details of the exception.</param>
  /// <param name="inner">A reference to an inner exception.</param>
  public DBConcurrencyException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Data.DBConcurrencyException` class.</summary>
  /// <param name="message">The error message that explains the reason for this exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  /// <param name="dataRows">An array containing the `System.Data.DataRow` objects whose update failure generated this exception.</param>
  public DBConcurrencyException(string message, Exception inner, DataRow[] dataRows);

  /// <summary>Copies the `System.Data.DataRow` objects whose update failure generated this exception, to the specified array of `System.Data.DataRow` objects.</summary>
  /// <param name="array">The one-dimensional array of `System.Data.DataRow` objects to copy the `System.Data.DataRow` objects into.</param>
  public void CopyToRows(DataRow[] array);

  /// <summary>Copies the `System.Data.DataRow` objects whose update failure generated this exception, to the specified array of `System.Data.DataRow` objects, starting at the specified destination array index.</summary>
  /// <param name="array">The one-dimensional array of `System.Data.DataRow` objects to copy the `System.Data.DataRow` objects into.</param>
  /// <param name="arrayIndex">The destination array index to start copying into.</param>
  public void CopyToRows(DataRow[] array, int arrayIndex);

  /// <summary>Populates the specified serialization information object with the data needed to serialize the `System.Data.DBConcurrencyException`.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` that holds the serialized data associated with the `System.Data.DBConcurrencyException`.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` that contains the source and destination of the serialized stream associated with the `System.Data.DBConcurrencyException`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is a null reference (`Nothing` in Visual Basic).</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
