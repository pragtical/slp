using System.Reflection;

/// <summary>Represents a delegate that is used to filter a list of members represented in an array of `System.Reflection.MemberInfo` objects.</summary>
/// <param name="m">The `System.Reflection.MemberInfo` object to which the filter is applied.</param>
/// <param name="filterCriteria">An arbitrary object used to filter the list.</param>
/// <returns>`true` to include the member in the filtered list; otherwise `false`.</returns>
public class MemberFilter : MulticastDelegate {

  /// <summary>Call `new MemberFilter(object, method)`.</summary>
  public MemberFilter(object object, IntPtr method);

  /// <summary>Call `Invoke(m, filterCriteria)` to obtain a `bool` value.</summary>
  public bool Invoke(MemberInfo m, object filterCriteria);

  /// <summary>Call `BeginInvoke(m, filterCriteria, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(MemberInfo m, object filterCriteria, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `bool` value.</summary>
  public bool EndInvoke(IAsyncResult result);
}
