using System.Runtime.Serialization;

/// <summary>Extends the `System.Runtime.Serialization.DataContractSerializer` class by providing methods for setting and getting an `System.Runtime.Serialization.ISerializationSurrogateProvider`.</summary>
public class DataContractSerializerExtensions {

  /// <summary>Returns the surrogate serialization provider for this serializer.</summary>
  /// <param name="serializer">The serializer which is being surrogated.</param>
  /// <returns>The surrogate serializer.</returns>
  public static ISerializationSurrogateProvider GetSerializationSurrogateProvider(DataContractSerializer serializer);

  /// <summary>Specifies a surrogate serialization provider for this `System.Runtime.Serialization.DataContractSerializer`.</summary>
  /// <param name="serializer">The serializer which is being surrogated.</param>
  /// <param name="provider">The surrogate serialization provider.</param>
  public static void SetSerializationSurrogateProvider(DataContractSerializer serializer, ISerializationSurrogateProvider provider);
}
