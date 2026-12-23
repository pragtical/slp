using System.Diagnostics;

/// <summary>A delegate that defines the signature of the `System.Diagnostics.ActivityListener` callbacks used in the sampling process.</summary>
/// <param name="options">The Activity creation options used by `System.Diagnostics.ActivityListener` callbacks to decide creating the Activity object or not.</param>
/// <returns>An object containing the sampling results, which indicate the amount of data to collect for the related `System.Diagnostics.Activity`.</returns>
public class SampleActivity<T> : MulticastDelegate {

  /// <summary>Call `new SampleActivity(object, method)`.</summary>
  public SampleActivity(object object, IntPtr method);

  /// <summary>Call `Invoke(options)` to obtain a `ActivitySamplingResult` value.</summary>
  public ActivitySamplingResult Invoke(ref ActivityCreationOptions<T> options);

  /// <summary>Call `BeginInvoke(options, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(ref ActivityCreationOptions<T> options, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(options, result)` to obtain a `ActivitySamplingResult` value.</summary>
  public ActivitySamplingResult EndInvoke(ref ActivityCreationOptions<T> options, IAsyncResult result);
}
