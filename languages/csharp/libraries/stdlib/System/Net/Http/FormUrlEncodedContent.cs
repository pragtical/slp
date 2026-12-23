using System.Net.Http;

/// <summary>A container for name/value tuples encoded using application/x-www-form-urlencoded MIME type.</summary>
public class FormUrlEncodedContent : ByteArrayContent {

  /// <summary>Initializes a new instance of the `System.Net.Http.FormUrlEncodedContent` class with a specific collection of name/value pairs.</summary>
  /// <param name="nameValueCollection">A collection of name/value pairs.</param>
  public FormUrlEncodedContent(IEnumerable<KeyValuePair<string,string>> nameValueCollection);
}
