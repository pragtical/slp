using System.Diagnostics;

/// <summary>An implementation of `System.Diagnostics.DistributedContextPropagator` determines if and how distributed context information is encoded and decoded as it traverses the network. The encoding can be transported over any network protocol that supports string key-value pairs. For example, when using HTTP, each key-value pair is an HTTP header. `System.Diagnostics.DistributedContextPropagator` injects values into and extracts values from carriers as string key-value pairs.</summary>
public class DistributedContextPropagator {

  /// <summary>Gets the set of field names this propagator is likely to read or write.</summary>
  /// <returns>The list of fields that will be used by the `DistributedContextPropagator`.</returns>
  public IReadOnlyCollection<string> Fields { get; }

  /// <summary>Get or set the process-wide propagator object to use as the current selected propagator.</summary>
  /// <returns>The currently selected process-wide propagator object.</returns>
  public static DistributedContextPropagator Current { get; set; }

  /// <summary>Injects the trace values stored in the `System.Diagnostics.Activity` object into a carrier. For example, into the headers of an HTTP request.</summary>
  /// <param name="activity">The Activity object has the distributed context to inject to the carrier.</param>
  /// <param name="carrier">The medium in which the distributed context will be stored.</param>
  /// <param name="setter">The callback method to invoke to set a named key-value pair on the carrier.</param>
  public void Inject(Activity activity, object carrier, PropagatorSetterCallback setter);

  /// <summary>Extracts the trace ID and trace state from an incoming request represented by the carrier. For example, from the headers of an HTTP request.</summary>
  /// <param name="carrier">The medium from which values will be read.</param>
  /// <param name="getter">The callback method to invoke to get the propagation trace ID and state from the carrier.</param>
  /// <param name="traceId">When this method returns, contains the trace ID extracted from the carrier.</param>
  /// <param name="traceState">When this method returns, contains the trace state extracted from the carrier.</param>
  public void ExtractTraceIdAndState(object carrier, PropagatorGetterCallback getter, out string traceId, out string traceState);

  /// <summary>Extracts the baggage key-value pair list from an incoming request represented by the carrier. For example, from the headers of an HTTP request.</summary>
  /// <param name="carrier">The medium from which values will be read.</param>
  /// <param name="getter">The callback method to invoke to get the propagation baggage list from the carrier.</param>
  /// <returns>Returns the extracted key-value pair list from the carrier.</returns>
  public IEnumerable<KeyValuePair<string,string>> ExtractBaggage(object carrier, PropagatorGetterCallback getter);

  /// <summary>Returns the default propagator object that `System.Diagnostics.DistributedContextPropagator.Current` will be initialized with.</summary>
  /// <returns>An instance of the `System.Diagnostics.DistributedContextPropagator` class.</returns>
  public static DistributedContextPropagator CreateDefaultPropagator();

  /// <summary>Returns a propagator that attempts to act transparently, emitting the same data on outbound network requests that was received on the inbound request. When encoding the outbound message, this propagator uses information from the request's root Activity, ignoring any intermediate Activities that may have been created while processing the request.</summary>
  /// <returns>An instance of the `System.Diagnostics.DistributedContextPropagator` class.</returns>
  public static DistributedContextPropagator CreatePassThroughPropagator();

  /// <summary>Returns a propagator that does not transmit any distributed context information in outbound network messages.</summary>
  /// <returns>An instance of the `System.Diagnostics.DistributedContextPropagator` class.</returns>
  public static DistributedContextPropagator CreateNoOutputPropagator();

  /// <summary>Returns a propagator that encodes and decodes distributed context and baggage information in a backward-compatible manner.</summary>
  public static DistributedContextPropagator CreatePreW3CPropagator();

  /// <summary>Returns a propagator that encodes and decodes distributed context information in accordance with the W3C Trace Context and Baggage specifications.</summary>
  public static DistributedContextPropagator CreateW3CPropagator();

  /// <summary>Represents the callback method that's used in the extract methods of propagators. The callback is invoked to look up the value of a named field.</summary>
  /// <param name="carrier">The medium used by propagators to read values from.</param>
  /// <param name="fieldName">The propagation field name.</param>
  /// <param name="fieldValue">When this method returns, contains the value that corresponds to `fieldName`. The value is non-`null` if there is only one value for the input field name.</param>
  /// <param name="fieldValues">When this method returns, contains a collection of values that correspond to `fieldName`. The value is non-`null` if there is more than one value for the input field name.</param>
  public class PropagatorGetterCallback : MulticastDelegate {

    /// <summary>Call `new PropagatorGetterCallback(object, method)`.</summary>
    public PropagatorGetterCallback(object object, IntPtr method);

    /// <summary>Call `Invoke(carrier, fieldName, fieldValue, fieldValues)`.</summary>
    public void Invoke(object carrier, string fieldName, out string fieldValue, out IEnumerable<string> fieldValues);

    /// <summary>Call `BeginInvoke(carrier, fieldName, fieldValue, fieldValues, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(object carrier, string fieldName, out string fieldValue, out IEnumerable<string> fieldValues, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(fieldValue, fieldValues, result)`.</summary>
    public void EndInvoke(out string fieldValue, out IEnumerable<string> fieldValues, IAsyncResult result);
  }

  /// <summary>Represents the callback method that's used in propagators' inject methods. This callback is invoked to set the value of a named field. Propagators may invoke it multiple times in order to set multiple fields.</summary>
  /// <param name="carrier">The medium used by propagators to write values to.</param>
  /// <param name="fieldName">The propagation field name.</param>
  /// <param name="fieldValue">The value corresponding to `fieldName`.</param>
  public class PropagatorSetterCallback : MulticastDelegate {

    /// <summary>Call `new PropagatorSetterCallback(object, method)`.</summary>
    public PropagatorSetterCallback(object object, IntPtr method);

    /// <summary>Call `Invoke(carrier, fieldName, fieldValue)`.</summary>
    public void Invoke(object carrier, string fieldName, string fieldValue);

    /// <summary>Call `BeginInvoke(carrier, fieldName, fieldValue, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(object carrier, string fieldName, string fieldValue, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(result)`.</summary>
    public void EndInvoke(IAsyncResult result);
  }
}
