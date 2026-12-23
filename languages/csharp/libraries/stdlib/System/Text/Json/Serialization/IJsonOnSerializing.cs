using System.Text.Json.Serialization;

/// <summary>Specifies that the type should have its `System.Text.Json.Serialization.IJsonOnSerializing.OnSerializing` method called before serialization occurs.</summary>
public interface IJsonOnSerializing {

  /// <summary>The method that is called before serialization.</summary>
  public void OnSerializing();
}
