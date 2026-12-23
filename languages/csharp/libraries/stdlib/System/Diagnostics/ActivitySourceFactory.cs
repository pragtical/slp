using System.Diagnostics;

/// <summary>Use `ActivitySourceFactory` from `System.Diagnostics.ActivitySourceFactory`.</summary>
public class ActivitySourceFactory {

  /// <summary>Call `Create(options)` to obtain a `ActivitySource` value.</summary>
  public ActivitySource Create(ActivitySourceOptions options);

  /// <summary>Call `Create(name, version, tags)` to obtain a `ActivitySource` value.</summary>
  public ActivitySource Create(string name, string version = "", IEnumerable<KeyValuePair<string,object>> tags = default);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}
