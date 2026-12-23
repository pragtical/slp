using System.Numerics;

/// <summary>Defines a mechanism for getting the multiplicative identity of a given type.</summary>
public interface IMultiplicativeIdentity<TSelf,TResult> {

  /// <summary>Gets the multiplicative identity of the current type.</summary>
  public static TResult MultiplicativeIdentity { get; }
}
