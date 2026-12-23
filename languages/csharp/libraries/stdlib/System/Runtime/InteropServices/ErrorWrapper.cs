using System.Runtime.InteropServices;

/// <summary>Wraps objects the marshaler should marshal as a `VT_ERROR`.</summary>
public class ErrorWrapper {

  /// <summary>Gets the error code of the wrapper.</summary>
  /// <returns>The HRESULT of the error.</returns>
  public int ErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ErrorWrapper` class with the HRESULT that corresponds to the exception supplied.</summary>
  /// <param name="e">The exception to be converted to an error code.</param>
  public ErrorWrapper(Exception e);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ErrorWrapper` class with the HRESULT of the error.</summary>
  /// <param name="errorCode">The HRESULT of the error.</param>
  public ErrorWrapper(int errorCode);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ErrorWrapper` class with an object containing the HRESULT of the error.</summary>
  /// <param name="errorCode">The object containing the HRESULT of the error.</param>
  /// <exception cref="T:System.ArgumentException">The `errorCode` parameter is not an `System.Int32` type.</exception>
  public ErrorWrapper(object errorCode);
}
