using System;

/// <summary>Represents a method that converts an object from one type to another type.</summary>
/// <param name="input">The object to convert.</param>
/// <returns>The `TOutput` that represents the converted `TInput`.</returns>
public class Converter<TInput,TOutput> : MulticastDelegate {

  /// <summary>Call `new Converter(object, method)`.</summary>
  public Converter(object object, IntPtr method);

  /// <summary>Call `Invoke(input)` to obtain a `TOutput` value.</summary>
  public TOutput Invoke(TInput input);

  /// <summary>Call `BeginInvoke(input, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(TInput input, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `TOutput` value.</summary>
  public TOutput EndInvoke(IAsyncResult result);
}
