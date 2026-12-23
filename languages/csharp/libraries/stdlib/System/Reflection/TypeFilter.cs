using System.Reflection;

/// <summary>Filters the classes represented in an array of `System.Type` objects.</summary>
/// <param name="m">The `Type` object to which the filter is applied.</param>
/// <param name="filterCriteria">An arbitrary object used to filter the list.</param>
/// <returns>`true` to include the `System.Type` in the filtered list; otherwise `false`.</returns>
public class TypeFilter : MulticastDelegate {

  /// <summary>Call `new TypeFilter(object, method)`.</summary>
  public TypeFilter(object object, IntPtr method);

  /// <summary>Call `Invoke(m, filterCriteria)` to obtain a `bool` value.</summary>
  public bool Invoke(Type m, object filterCriteria);

  /// <summary>Call `BeginInvoke(m, filterCriteria, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(Type m, object filterCriteria, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `bool` value.</summary>
  public bool EndInvoke(IAsyncResult result);
}
