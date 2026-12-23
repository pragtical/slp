using System.Runtime.Remoting;

/// <summary>Wraps marshal-by-value object references, allowing them to be returned through an indirection.</summary>
public class ObjectHandle : MarshalByRefObject {

  /// <summary>Initializes an instance of the `System.Runtime.Remoting.ObjectHandle` class, wrapping the given object `o`.</summary>
  /// <param name="o">The object that is wrapped by the new `System.Runtime.Remoting.ObjectHandle`.</param>
  public ObjectHandle(object o);

  /// <summary>Returns the wrapped object.</summary>
  /// <returns>The wrapped object.</returns>
  public object Unwrap();
}
