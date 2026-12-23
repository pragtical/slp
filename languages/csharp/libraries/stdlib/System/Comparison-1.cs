using System;

/// <summary>Represents the method that compares two objects of the same type.</summary>
/// <param name="x">The first object to compare.</param>
/// <param name="y">The second object to compare.</param>
/// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than 0```x` is less than `y`.```` 0```x` equals `y`.```` Greater than 0```x` is greater than `y`.```</returns>
public class Comparison<T> : MulticastDelegate {

  /// <summary>Call `new Comparison(object, method)`.</summary>
  public Comparison(object object, IntPtr method);

  /// <summary>Call `Invoke(x, y)` to obtain a `int` value.</summary>
  public int Invoke(T x, T y);

  /// <summary>Call `BeginInvoke(x, y, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T x, T y, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `int` value.</summary>
  public int EndInvoke(IAsyncResult result);
}
