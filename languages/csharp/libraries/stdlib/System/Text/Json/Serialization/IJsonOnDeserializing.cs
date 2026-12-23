using System.Text.Json.Serialization;

/// <summary>Specifies that the type should have its `System.Text.Json.Serialization.IJsonOnDeserializing.OnDeserializing` method called before deserialization occurs.</summary>
public interface IJsonOnDeserializing {

  /// <summary>The method that is called before deserialization.</summary>
  public void OnDeserializing();
}
