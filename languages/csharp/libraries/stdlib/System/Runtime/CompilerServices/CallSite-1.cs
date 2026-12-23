using System.Runtime.CompilerServices;

/// <summary>Dynamic site type.</summary>
public class CallSite<T> : CallSite {

  /// <summary>The Level 0 cache - a delegate specialized based on the site history.</summary>
  public T Target;

  /// <summary>The update delegate. Called when the dynamic site experiences cache miss.</summary>
  /// <returns>The update delegate.</returns>
  public T Update { get; }

  /// <summary>Creates an instance of the dynamic call site, initialized with the binder responsible for the runtime binding of the dynamic operations at this call site.</summary>
  /// <param name="binder">The binder responsible for the runtime binding of the dynamic operations at this call site.</param>
  /// <returns>The new instance of dynamic call site.</returns>
  public static CallSite<T> Create(CallSiteBinder binder);
}
