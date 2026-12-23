using System.Net.Mime;

/// <summary>Specifies the media type information for an email message attachment.</summary>
public class MediaTypeNames {

  /// <summary>Specifies the kind of application data in an email message attachment.</summary>
  public class Application {

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data consists of url-encoded key-value pairs.</summary>
    public const string FormUrlEncoded;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in gzip format.</summary>
    public const string GZip;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in JSON format.</summary>
    public const string Json;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in JSON patch format.</summary>
    public const string JsonPatch;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in JSON text sequence format.</summary>
    public const string JsonSequence;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in Web Application Manifest.</summary>
    public const string Manifest;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is not interpreted.</summary>
    public const string Octet;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in Portable Document Format (PDF).</summary>
    public const string Pdf;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in JSON problem detail format.</summary>
    public const string ProblemJson;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in XML problem detail format.</summary>
    public const string ProblemXml;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in Rich Text Format (RTF).</summary>
    public const string Rtf;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is a SOAP document.</summary>
    public const string Soap;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in WASM format.</summary>
    public const string Wasm;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in XML format.</summary>
    public const string Xml;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in XML Document Type Definition format.</summary>
    public const string XmlDtd;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in XML patch format.</summary>
    public const string XmlPatch;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is in YAML format.</summary>
    public const string Yaml;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Application` data is compressed.</summary>
    public const string Zip;
  }

  /// <summary>Specifies the kind of font data in an email message attachment.</summary>
  public class Font {

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in font type collection format.</summary>
    public const string Collection;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in OpenType Layout (OTF) format.</summary>
    public const string Otf;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in SFNT format.</summary>
    public const string Sfnt;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in TrueType font (TTF) format.</summary>
    public const string Ttf;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in WOFF format.</summary>
    public const string Woff;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Font` data is in WOFF2 format.</summary>
    public const string Woff2;
  }

  /// <summary>Specifies the type of image data in an email message attachment.</summary>
  public class Image {

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in AVIF format.</summary>
    public const string Avif;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in BMP format.</summary>
    public const string Bmp;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in Graphics Interchange Format (GIF).</summary>
    public const string Gif;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in ICO format.</summary>
    public const string Icon;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in Joint Photographic Experts Group (JPEG) format.</summary>
    public const string Jpeg;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in PNG format.</summary>
    public const string Png;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in SVG format.</summary>
    public const string Svg;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in Tagged Image File Format (TIFF).</summary>
    public const string Tiff;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Image` data is in WebP format.</summary>
    public const string Webp;
  }

  /// <summary>Specifies the kind of multipart data in an email message attachment.</summary>
  public class Multipart {

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Multipart` data consists of multiple byte ranges.</summary>
    public const string ByteRanges;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Multipart` data is in form data format.</summary>
    public const string FormData;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Multipart` data is in mixed format.</summary>
    public const string Mixed;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Multipart` data is in related format.</summary>
    public const string Related;
  }

  /// <summary>Specifies the type of text data in an email message attachment.</summary>
  public class Text {

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in CSS format.</summary>
    public const string Css;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in CSV format.</summary>
    public const string Csv;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in event stream format.</summary>
    public const string EventStream;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in HTML format.</summary>
    public const string Html;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in JavaScript format.</summary>
    public const string JavaScript;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in Markdown format.</summary>
    public const string Markdown;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in plain text format.</summary>
    public const string Plain;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in Rich Text Format (RTF).</summary>
    public const string RichText;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in Rich Text Format (RTF).</summary>
    public const string Rtf;

    /// <summary>Specifies that the `System.Net.Mime.MediaTypeNames.Text` data is in XML format.</summary>
    public const string Xml;
  }

  /// <summary>Use `Video` from `System.Net.Mime.MediaTypeNames.Video`.</summary>
  public class Video {

    /// <summary>Read `Video.Mp4` as a `string` value.</summary>
    public const string Mp4;

    /// <summary>Read `Video.Mpeg` as a `string` value.</summary>
    public const string Mpeg;

    /// <summary>Read `Video.Ogg` as a `string` value.</summary>
    public const string Ogg;

    /// <summary>Read `Video.QuickTime` as a `string` value.</summary>
    public const string QuickTime;

    /// <summary>Read `Video.WebM` as a `string` value.</summary>
    public const string WebM;
  }
}
