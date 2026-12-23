using System.Diagnostics;

/// <summary>Provides an implementation of the abstract `System.Diagnostics.DiagnosticSource` class that represents a named place to which a source sends its information (events).</summary>
public class DiagnosticListener : DiagnosticSource {

  /// <summary>Gets the collection of listeners for this `System.Diagnostics.DiagnosticListener`.</summary>
  public static IObservable<DiagnosticListener> AllListeners { get; }

  /// <summary>Gets the name of this `System.Diagnostics.DiagnosticListener`.</summary>
  /// <returns>The name of the `System.Diagnostics.DiagnosticListener`.</returns>
  public string Name { get; }

  /// <summary>Creates a new `System.Diagnostics.DiagnosticListener`.</summary>
  /// <param name="name">The name of this `System.Diagnostics.DiagnosticListener`.</param>
  public DiagnosticListener(string name);

  /// <summary>Disposes the NotificationListeners.</summary>
  public void Dispose();

  /// <summary>Determines whether there are any registered subscribers.</summary>
  /// <returns>`true` if there are any registered subscribers, `false` otherwise.</returns>
  public bool IsEnabled();

  /// <summary>Checks whether the `System.Diagnostics.DiagnosticListener` is enabled.</summary>
  /// <param name="name">The name of the event to check.</param>
  /// <returns>`true` if notifications are enabled; otherwise, `false`.</returns>
  public bool IsEnabled(string name);

  /// <summary>Checks if any subscriber to the diagnostic events is interested in receiving events with this name. Subscribers indicate their interest using a delegate provided in `erload:System.Diagnostics.DiagnosticListener.Subscribe`.</summary>
  /// <param name="name">The name of the event to check.</param>
  /// <param name="arg1">The object that represents a context.</param>
  /// <param name="arg2">The object that represents a context.</param>
  /// <returns>`true` if it is enabled, `false` otherwise.</returns>
  public bool IsEnabled(string name, object arg1, object arg2 = default);

  /// <summary>Adds a subscriber.</summary>
  /// <param name="observer">A subscriber.</param>
  /// <returns>A reference to an interface that allows the listener to stop receiving notifications before the `System.Diagnostics.DiagnosticSource` has finished sending them.</returns>
  public IDisposable Subscribe(IObserver<KeyValuePair<string,object>> observer);

  /// <summary>Adds a subscriber, and optionally filters events based on their name and up to two context objects.</summary>
  /// <param name="observer">A subscriber.</param>
  /// <param name="isEnabled">A delegate that filters events based on their name and up to two context objects (which can be `null`), or `null` to if an event filter is not desirable.</param>
  /// <returns>A reference to an interface that allows the listener to stop receiving notifications before the `System.Diagnostics.DiagnosticSource` has finished sending them.</returns>
  public IDisposable Subscribe(IObserver<KeyValuePair<string,object>> observer, Func<string,object,object,bool> isEnabled);

  /// <summary>Adds a subscriber, and optionally filters events based on their name.</summary>
  /// <param name="observer">A subscriber.</param>
  /// <param name="isEnabled">A delegate that filters events based on their name (`System.String`). The delegate should return `true` if the event is enabled.</param>
  /// <returns>A reference to an interface that allows the listener to stop receiving notifications before the `System.Diagnostics.DiagnosticSource` has finished sending them.</returns>
  public IDisposable Subscribe(IObserver<KeyValuePair<string,object>> observer, Predicate<string> isEnabled);

  /// <summary>Returns a string with the name of this DiagnosticListener.</summary>
  /// <returns>The name of this DiagnosticListener.</returns>
  public string ToString();

  /// <summary>Logs a notification.</summary>
  /// <param name="name">The name of the event to log.</param>
  /// <param name="value">An object that represents the payload for the event.</param>
  public void Write(string name, object value);

  /// <summary>Invokes the OnActivityExport method of all the subscribers.</summary>
  /// <param name="activity">The activity affected by an external event.</param>
  /// <param name="payload">An object that represents the outgoing request.</param>
  public void OnActivityExport(Activity activity, object payload);

  /// <summary>Invokes the OnActivityImport method of all the subscribers.</summary>
  /// <param name="activity">The activity affected by an external event.</param>
  /// <param name="payload">An object that represents the incoming request.</param>
  public void OnActivityImport(Activity activity, object payload);

  /// <summary>Adds a subscriber, optionally filters events based on their name and up to two context objects, and specifies methods to call when providers import or export activites from outside the process.</summary>
  /// <param name="observer">A subscriber.</param>
  /// <param name="isEnabled">A delegate that filters events based on their name and up to two context objects (which can be `null`), or `null` if an event filter is not desirable.</param>
  /// <param name="onActivityImport">An action delegate that receives the activity affected by an external event and an object that represents the incoming request.</param>
  /// <param name="onActivityExport">An action delegate that receives the activity affected by an external event and an object that represents the outgoing request.</param>
  /// <returns>A reference to an interface that allows the listener to stop receiving notifications before the `System.Diagnostics.DiagnosticSource` has finished sending them.</returns>
  public IDisposable Subscribe(IObserver<KeyValuePair<string,object>> observer, Func<string,object,object,bool> isEnabled, Action<Activity,object> onActivityImport = default, Action<Activity,object> onActivityExport = default);
}
