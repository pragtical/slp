using System.IO.Enumeration;

/// <summary>Allows utilizing custom filter predicates and transform delegates for enumeration purposes.</summary>
public class FileSystemEnumerable<TResult> {

  /// <summary>Gets or sets the predicate that can be used to verify if the TResults should be included.</summary>
  /// <returns>The include predicate.</returns>
  public FindPredicate<TResult> ShouldIncludePredicate { get; set; }

  /// <summary>Gets or sets the predicate that can be used to verify if the TResults should be recursed.</summary>
  /// <returns>The recurse predicate.</returns>
  public FindPredicate<TResult> ShouldRecursePredicate { get; set; }

  /// <summary>Call `new FileSystemEnumerable(directory, transform, options)`.</summary>
  public FileSystemEnumerable(string directory, FindTransform<TResult> transform, EnumerationOptions options = default);

  /// <summary>Retrieves the enumerator for this type of result.</summary>
  /// <returns>An enumerator.</returns>
  public IEnumerator<TResult> GetEnumerator();

  /// <summary>Encapsulates a method for filtering out find results.</summary>
  /// <param name="entry">A reference to the file system entry that will be evaluated with the predicate condition.</param>
  /// <returns>`true` if the predicate condition is met; otherwise, `false`.</returns>
  public class FindPredicate<TResult> : MulticastDelegate {

    /// <summary>Call `new FindPredicate(object, method)`.</summary>
    public FindPredicate(object object, IntPtr method);

    /// <summary>Call `Invoke(entry)` to obtain a `bool` value.</summary>
    public bool Invoke(ref FileSystemEntry entry);

    /// <summary>Call `BeginInvoke(entry, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(ref FileSystemEntry entry, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(entry, result)` to obtain a `bool` value.</summary>
    public bool EndInvoke(ref FileSystemEntry entry, IAsyncResult result);
  }

  /// <summary>Encapsulates a method for transforming raw find data into a result.</summary>
  /// <param name="entry">A reference to the file system entry that will be evaluated with the predicate condition.</param>
  /// <returns>An instance of the type that this delegate encapsulates.</returns>
  public class FindTransform<TResult> : MulticastDelegate {

    /// <summary>Call `new FindTransform(object, method)`.</summary>
    public FindTransform(object object, IntPtr method);

    /// <summary>Call `Invoke(entry)` to obtain a `TResult` value.</summary>
    public TResult Invoke(ref FileSystemEntry entry);

    /// <summary>Call `BeginInvoke(entry, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(ref FileSystemEntry entry, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(entry, result)` to obtain a `TResult` value.</summary>
    public TResult EndInvoke(ref FileSystemEntry entry, IAsyncResult result);
  }
}
