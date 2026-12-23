using System.Net.Mime;

/// <summary>Use `MediaTypeMap` from `System.Net.Mime.MediaTypeMap`.</summary>
public class MediaTypeMap {

  /// <summary>Call `MediaTypeMap.GetExtension(mediaType)` to obtain a `string` value.</summary>
  public static string GetExtension(ReadOnlySpan<char> mediaType);

  /// <summary>Call `MediaTypeMap.GetExtension(mediaType)` to obtain a `string` value.</summary>
  public static string GetExtension(string mediaType);

  /// <summary>Call `MediaTypeMap.GetMediaType(pathOrExtension)` to obtain a `string` value.</summary>
  public static string GetMediaType(ReadOnlySpan<char> pathOrExtension);

  /// <summary>Call `MediaTypeMap.GetMediaType(pathOrExtension)` to obtain a `string` value.</summary>
  public static string GetMediaType(string pathOrExtension);
}
