using System.Data;

/// <summary>Describes the current state of the connection to a data source.</summary>
public enum ConnectionState {

  /// <summary>The connection is closed.</summary>
  Closed,

  /// <summary>The connection is open.</summary>
  Open,

  /// <summary>The connection object is connecting to the data source.</summary>
  Connecting,

  /// <summary>The connection object is executing a command. (This value is reserved for future versions of the product.)</summary>
  Executing,

  /// <summary>The connection object is retrieving data. (This value is reserved for future versions of the product.)</summary>
  Fetching,

  /// <summary>The connection to the data source is broken. This can occur only after the connection has been opened. A connection in this state may be closed and then re-opened. (This value is reserved for future versions of the product.)</summary>
  Broken,
}
