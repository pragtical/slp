using System.Runtime.CompilerServices;

/// <summary>Allows users of async-enumerable methods to mark the parameter that should receive the cancellation token value from `System.Collections.Generic.IAsyncEnumerable.GetAsyncEnumerator(System.Threading.CancellationToken)`.</summary>
public class EnumeratorCancellationAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.EnumeratorCancellationAttribute` class.</summary>
  public EnumeratorCancellationAttribute();
}
