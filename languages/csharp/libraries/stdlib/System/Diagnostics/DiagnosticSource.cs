using System.Diagnostics;

/// <summary>An abstract class that allows code to be instrumented for production-time logging of rich data payloads for consumption within the process that was instrumented.</summary>
public class DiagnosticSource {

  /// <summary>Verifies if the notification event is enabled.</summary>
  /// <param name="name">The name of the event being written.</param>
  /// <returns>`true` if the notification event is enabled, `false` otherwise.</returns>
  public bool IsEnabled(string name);

  /// <summary>Verifies it the notification event is enabled.</summary>
  /// <param name="name">The name of the event being written.</param>
  /// <param name="arg1">An object that represents the additional context for IsEnabled. Consumers should expect to receive `null`, which might indicate that producer called pure IsEnabled(string) to check if consumer wants to get notifications for such events at all. Based on that, producer may call IsEnabled(string, object, object) again with non-`null` context.</param>
  /// <param name="arg2">Optional. An object that represents the additional context for IsEnabled. `null` by default. Consumers should expect to receive `null`, which might indicate that producer called pure IsEnabled(string) or producer passed all necessary context in `arg1`.</param>
  /// <returns>`true` if the notification event is enabled, `false` otherwise.</returns>
  public bool IsEnabled(string name, object arg1, object arg2 = default);

  /// <summary>Provides a generic way of logging complex payloads.</summary>
  /// <param name="name">The name of the event being written.</param>
  /// <param name="value">An object that represents the value being passed as a payload for the event. This is often an anonymous type that contains several subvalues.</param>
  public void Write(string name, object value);

  /// <summary>Provides a generic way of logging complex payloads.</summary>
  /// <param name="name">The name of the event being written.</param>
  /// <param name="value">An object that represents the value being passed as a payload for the event. This is often an anonymous type that contains several subvalues.</param>
  public void Write<T>(string name, T value);

  /// <summary>Transfers state from an activity to some event or operation, such as an outgoing HTTP request, that will occur outside the process.</summary>
  /// <param name="activity">The activity affected by an external event.</param>
  /// <param name="payload">An object that represents the outgoing request.</param>
  public void OnActivityExport(Activity activity, object payload);

  /// <summary>Transfers state to an activity from some event or operation, such as an incoming request, that occurred outside the process.</summary>
  /// <param name="activity">The activity affected by an external event.</param>
  /// <param name="payload">A payload that represents the incoming request.</param>
  public void OnActivityImport(Activity activity, object payload);

  /// <summary>Starts an `System.Diagnostics.Activity` and writes a start event.</summary>
  /// <param name="activity">The `System.Diagnostics.Activity` to be started.</param>
  /// <param name="args">An object that represent the value being passed as a payload for the event.</param>
  /// <returns>The started activity for convenient chaining.</returns>
  public Activity StartActivity(Activity activity, object args);

  /// <summary>Starts an `` and writes a start event.</summary>
  /// <param name="activity">The `` to be started.</param>
  /// <param name="args">An object that represent the value being passed as a payload for the event.</param>
  /// <returns>The started activity for convenient chaining.</returns>
  public Activity StartActivity<T>(Activity activity, T args);

  /// <summary>Stops the given `System.Diagnostics.Activity`, maintains the global `System.Diagnostics.Activity.Current` activity, and notifies consumers that the `System.Diagnostics.Activity` was stopped.</summary>
  /// <param name="activity">The activity to be stopped.</param>
  /// <param name="args">An object that represents the value passed as a payload for the event.</param>
  public void StopActivity(Activity activity, object args);

  /// <summary>Starts an `` and writes a start event.</summary>
  /// <param name="activity">The `` to be started.</param>
  /// <param name="args">An object that represent the value being passed as a payload for the event.</param>
  /// <returns>The started activity for convenient chaining.</returns>
  public void StopActivity<T>(Activity activity, T args);
}
