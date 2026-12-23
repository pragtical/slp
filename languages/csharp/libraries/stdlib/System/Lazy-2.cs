using System;

/// <summary>Provides a lazy indirect reference to an object and its associated metadata for use by the Managed Extensibility Framework.</summary>
public class Lazy<T,TMetadata> : Lazy<T> {

  /// <summary>Gets the metadata associated with the referenced object.</summary>
  /// <returns>The metadata associated with the referenced object.</returns>
  public TMetadata Metadata { get; }

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata that uses the specified function to get the referenced object.</summary>
  /// <param name="valueFactory">A function that returns the referenced object.</param>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  public Lazy(Func<T> valueFactory, TMetadata metadata);

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata and thread safety value that uses the specified function to get the referenced object.</summary>
  /// <param name="valueFactory">A function that returns the referenced object.</param>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  /// <param name="isThreadSafe">Indicates whether the `System.Lazy` object that is created will be thread-safe.</param>
  public Lazy(Func<T> valueFactory, TMetadata metadata, bool isThreadSafe);

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata and thread synchronization mode that uses the specified function to get the referenced object.</summary>
  /// <param name="valueFactory">A function that returns the referenced object.</param>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  /// <param name="mode">The thread synchronization mode.</param>
  public Lazy(Func<T> valueFactory, TMetadata metadata, LazyThreadSafetyMode mode);

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata.</summary>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  public Lazy(TMetadata metadata);

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata and thread safety value.</summary>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  /// <param name="isThreadSafe">Indicates whether the `System.Lazy` object that is created will be thread-safe.</param>
  public Lazy(TMetadata metadata, bool isThreadSafe);

  /// <summary>Initializes a new instance of the `System.Lazy` class with the specified metadata and thread synchronization mode.</summary>
  /// <param name="metadata">The metadata associated with the referenced object.</param>
  /// <param name="mode">The thread synchronization mode.</param>
  public Lazy(TMetadata metadata, LazyThreadSafetyMode mode);
}
