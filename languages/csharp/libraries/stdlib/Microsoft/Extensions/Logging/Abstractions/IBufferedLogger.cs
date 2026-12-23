using Microsoft.Extensions.Logging.Abstractions;

/// <summary>Represents the ability of a logging provider to support buffered logging.</summary>
public interface IBufferedLogger {

  /// <summary>Delivers a batch of buffered log records to a logging provider.</summary>
  /// <param name="records">The buffered log records to log.</param>
  public void LogRecords(IEnumerable<BufferedLogRecord> records);
}
