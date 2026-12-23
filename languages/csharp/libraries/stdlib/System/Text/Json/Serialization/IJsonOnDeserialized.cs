using System.Text.Json.Serialization;

/// <summary>Specifies that the JSON type should have its `System.Text.Json.Serialization.IJsonOnDeserialized.OnDeserialized` method called after deserialization occurs.</summary>
public interface IJsonOnDeserialized {

  /// <summary>The method that is called after deserialization.</summary>
  public void OnDeserialized();
}
