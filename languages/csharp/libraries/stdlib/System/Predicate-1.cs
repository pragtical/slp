using System;

/// <summary>Represents the method that defines a set of criteria and determines whether the specified object meets those criteria.</summary>
/// <param name="obj">The object to compare against the criteria defined within the method represented by this delegate.</param>
/// <returns>`true` if `obj` meets the criteria defined within the method represented by this delegate; otherwise, `false`.</returns>
public class Predicate<T> : MulticastDelegate {

  /// <summary>Call `new Predicate(object, method)`.</summary>
  public Predicate(object object, IntPtr method);

  /// <summary>Call `Invoke(obj)` to obtain a `bool` value.</summary>
  public bool Invoke(T obj);

  /// <summary>Call `BeginInvoke(obj, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T obj, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `bool` value.</summary>
  public bool EndInvoke(IAsyncResult result);
}
