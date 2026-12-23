using System.Data;

/// <summary>Provides data for the state change event of a .NET data provider.</summary>
public class StateChangeEventArgs : EventArgs {

  /// <summary>Gets the new state of the connection. The connection object will be in the new state already when the event is fired.</summary>
  /// <returns>One of the `System.Data.ConnectionState` values.</returns>
  public ConnectionState CurrentState { get; }

  /// <summary>Gets the original state of the connection.</summary>
  /// <returns>One of the `System.Data.ConnectionState` values.</returns>
  public ConnectionState OriginalState { get; }

  /// <summary>Initializes a new instance of the `System.Data.StateChangeEventArgs` class, when given the original state and the current state of the object.</summary>
  /// <param name="originalState">One of the `System.Data.ConnectionState` values.</param>
  /// <param name="currentState">One of the `System.Data.ConnectionState` values.</param>
  public StateChangeEventArgs(ConnectionState originalState, ConnectionState currentState);
}
