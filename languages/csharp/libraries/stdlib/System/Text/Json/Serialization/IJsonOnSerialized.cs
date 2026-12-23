using System.Text.Json.Serialization;

/// <summary>Specifies that the type should have its `System.Text.Json.Serialization.IJsonOnSerialized.OnSerialized` method called after serialization occurs.</summary>
public interface IJsonOnSerialized {

  /// <summary>The method that is called after serialization.</summary>
  public void OnSerialized();
}
