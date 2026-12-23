using Microsoft.Extensions.Primitives;

/// <summary>Propagates notifications that a change has occurred.</summary>
public class ChangeToken {

  /// <summary>Registers the `changeTokenConsumer` action to be called whenever the token produced changes.</summary>
  /// <param name="changeTokenProducer">Produces the change token.</param>
  /// <param name="changeTokenConsumer">Action called when the token changes. The token is re-registered once the action returns.</param>
  /// <returns>An `System.IDisposable` that, when disposed, unregisters the consumer.</returns>
  public static IDisposable OnChange(Func<IChangeToken> changeTokenProducer, Action changeTokenConsumer);

  /// <summary>Registers the `changeTokenConsumer` function to be called whenever the token produced changes.</summary>
  /// <param name="changeTokenProducer">Produces the change token.</param>
  /// <param name="changeTokenConsumer">Function called when the token changes. The token is only re-registered once the returned `System.Threading.Tasks.Task` completes.</param>
  /// <returns>An `System.IDisposable` that, when disposed, unregisters the consumer.</returns>
  public static IDisposable OnChange(Func<IChangeToken> changeTokenProducer, Func<Task> changeTokenConsumer);

  /// <summary>Registers the `changeTokenConsumer` action to be called whenever the token produced changes.</summary>
  /// <param name="changeTokenProducer">Produces the change token.</param>
  /// <param name="changeTokenConsumer">Action called when the token changes. The token is re-registered once the action returns.</param>
  /// <param name="state">state for the consumer.</param>
  /// <returns>An `System.IDisposable` that, when disposed, unregisters the consumer.</returns>
  public static IDisposable OnChange<TState>(Func<IChangeToken> changeTokenProducer, Action<TState> changeTokenConsumer, TState state);

  /// <summary>Registers the `changeTokenConsumer` function to be called whenever the token produced changes.</summary>
  /// <param name="changeTokenProducer">Produces the change token.</param>
  /// <param name="changeTokenConsumer">Function called when the token changes. The token is only re-registered once the returned `System.Threading.Tasks.Task` completes.</param>
  /// <param name="state">state for the consumer.</param>
  /// <returns>An `System.IDisposable` that, when disposed, unregisters the consumer.</returns>
  public static IDisposable OnChange<TState>(Func<IChangeToken> changeTokenProducer, Func<TState,Task> changeTokenConsumer, TState state);
}
