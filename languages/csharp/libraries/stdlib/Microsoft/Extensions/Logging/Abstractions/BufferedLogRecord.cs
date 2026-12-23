using Microsoft.Extensions.Logging.Abstractions;

/// <summary>Represents a buffered log record to be written in batch to an `Microsoft.Extensions.Logging.Abstractions.IBufferedLogger`.</summary>
public class BufferedLogRecord {

  /// <summary>Gets the time when the log record was first created.</summary>
  public DateTimeOffset Timestamp { get; }

  /// <summary>Gets the record's logging severity level.</summary>
  public LogLevel LogLevel { get; }

  /// <summary>Gets the record's event ID.</summary>
  public EventId EventId { get; }

  /// <summary>Gets an exception string for this record.</summary>
  public string Exception { get; }

  /// <summary>Gets an activity span ID for this record, representing the state of the thread that created the record.</summary>
  public Nullable<ActivitySpanId> ActivitySpanId { get; }

  /// <summary>Gets an activity trace ID for this record, representing the state of the thread that created the record.</summary>
  public Nullable<ActivityTraceId> ActivityTraceId { get; }

  /// <summary>Gets the ID of the thread that created the log record.</summary>
  public Nullable<int> ManagedThreadId { get; }

  /// <summary>Gets the formatted log message.</summary>
  public string FormattedMessage { get; }

  /// <summary>Gets the original log message template.</summary>
  public string MessageTemplate { get; }

  /// <summary>Gets the variable set of name/value pairs associated with the record.</summary>
  public IReadOnlyList<KeyValuePair<string,object>> Attributes { get; }
}
