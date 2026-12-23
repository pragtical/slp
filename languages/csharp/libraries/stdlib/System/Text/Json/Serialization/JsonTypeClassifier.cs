using System.Text.Json.Serialization;

/// <summary>Use `JsonTypeClassifier` from `System.Text.Json.Serialization.JsonTypeClassifier`.</summary>
public class JsonTypeClassifier : MulticastDelegate {

  /// <summary>Call `new JsonTypeClassifier(object, method)`.</summary>
  public JsonTypeClassifier(object object, IntPtr method);

  /// <summary>Call `Invoke(reader)` to obtain a `Type` value.</summary>
  public Type Invoke(ref Utf8JsonReader reader);

  /// <summary>Call `BeginInvoke(reader, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(ref Utf8JsonReader reader, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(reader, result)` to obtain a `Type` value.</summary>
  public Type EndInvoke(ref Utf8JsonReader reader, IAsyncResult result);
}
