using System.Threading;

/// <summary>Represents ambient data that is local to a given asynchronous control flow, such as an asynchronous method.</summary>
public class AsyncLocal<T> {

  /// <summary>Gets or sets the value of the ambient data.</summary>
  /// <returns>The value of the ambient data. If no value has been set, the returned value is `default(T)`.</returns>
  public T Value { get; set; }

  /// <summary>Instantiates an `System.Threading.AsyncLocal` instance that does not receive change notifications.</summary>
  public AsyncLocal();

  /// <summary>Instantiates an `System.Threading.AsyncLocal` local instance that receives change notifications.</summary>
  /// <param name="valueChangedHandler">The delegate that is called whenever the current value changes on any thread.</param>
  public AsyncLocal(Action<AsyncLocalValueChangedArgs<T>> valueChangedHandler);
}
