using System.Runtime.InteropServices.JavaScript;

/// <summary>Represents the JavaScript host environment where the .NET runtime is currently operating.</summary>
public class JSHost {

  /// <summary>Returns a proxy for the globalThis JavaScript host object.</summary>
  public static JSObject GlobalThis { get; }

  /// <summary>Returns a proxy for the JavaScript module that contains the .NET runtime.</summary>
  public static JSObject DotnetInstance { get; }

  /// <summary>Downloads and instantiates an ES6 module from the provided URL, via the JavaScript host's dynamic import API. If a module with the provided `moduleName` has previously been instantiated, it will be returned instead.</summary>
  /// <param name="moduleName">Globally unique identifier of the ES6 module, which is used by `System.Runtime.InteropServices.JavaScript.JSImportAttribute.#ctor(System.String,System.String)`.</param>
  /// <param name="moduleUrl">The location of the module file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A proxy for the JavaScript object that contains the module's exports.</returns>
  public static Task<JSObject> ImportAsync(string moduleName, string moduleUrl, CancellationToken cancellationToken = default);
}
