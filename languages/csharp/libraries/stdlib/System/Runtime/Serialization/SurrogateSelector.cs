using System.Runtime.Serialization;

/// <summary>Assists formatters in selection of the serialization surrogate to delegate the serialization or deserialization process to.</summary>
public class SurrogateSelector {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SurrogateSelector` class.</summary>
  public SurrogateSelector();

  /// <summary>Adds a surrogate to the list of checked surrogates.</summary>
  /// <param name="type">The `System.Type` for which the surrogate is required.</param>
  /// <param name="context">The context-specific data.</param>
  /// <param name="surrogate">The surrogate to call for this type.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` or `surrogate` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A surrogate already exists for this type and context.</exception>
  public void AddSurrogate(Type type, StreamingContext context, ISerializationSurrogate surrogate);

  /// <summary>Adds the specified `System.Runtime.Serialization.ISurrogateSelector` that can handle a particular object type to the list of surrogates.</summary>
  /// <param name="selector">The surrogate selector to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `selector` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The selector is already on the list of selectors.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void ChainSelector(ISurrogateSelector selector);

  /// <summary>Returns the next selector on the chain of selectors.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The next `System.Runtime.Serialization.ISurrogateSelector` on the chain of selectors.</returns>
  public ISurrogateSelector GetNextSelector();

  /// <summary>Returns the surrogate for a particular type.</summary>
  /// <param name="type">The `System.Type` for which the surrogate is requested.</param>
  /// <param name="context">The streaming context.</param>
  /// <param name="selector">The surrogate to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The surrogate for a particular type.</returns>
  public ISerializationSurrogate GetSurrogate(Type type, StreamingContext context, out ISurrogateSelector selector);

  /// <summary>Removes the surrogate associated with a given type.</summary>
  /// <param name="type">The `System.Type` for which to remove the surrogate.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` for the current surrogate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  public void RemoveSurrogate(Type type, StreamingContext context);
}
