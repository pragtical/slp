using System.Runtime.Serialization;

/// <summary>Indicates a serialization surrogate selector class.</summary>
public interface ISurrogateSelector {

  /// <summary>Specifies the next `System.Runtime.Serialization.ISurrogateSelector` for surrogates to examine if the current instance does not have a surrogate for the specified type and assembly in the specified context.</summary>
  /// <param name="selector">The next surrogate selector to examine.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void ChainSelector(ISurrogateSelector selector);

  /// <summary>Returns the next surrogate selector in the chain.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The next surrogate selector in the chain or `null`.</returns>
  public ISurrogateSelector GetNextSelector();

  /// <summary>Finds the surrogate that represents the specified object's type, starting with the specified surrogate selector for the specified serialization context.</summary>
  /// <param name="type">The `System.Type` of object (class) that needs a surrogate.</param>
  /// <param name="context">The source or destination context for the current serialization.</param>
  /// <param name="selector">When this method returns, contains a `System.Runtime.Serialization.ISurrogateSelector` that holds a reference to the surrogate selector where the appropriate surrogate was found. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The appropriate surrogate for the given type in the given context.</returns>
  public ISerializationSurrogate GetSurrogate(Type type, StreamingContext context, out ISurrogateSelector selector);
}
