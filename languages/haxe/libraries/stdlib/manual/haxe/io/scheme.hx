import haxe.io.Scheme;

/** A scheme consists of a sequence of characters beginning with a letter and followed by any combination of letters, digits, plus (+, period (.), or hyphen (-). */
class Scheme {

  /** Use `Scheme.Data:Scheme = "data"` in the `haxe.io.Scheme` API. */
  var Data: Scheme = "data"

  /** Use `Scheme.File:Scheme = "file"` in the `haxe.io.Scheme` API. */
  var File: Scheme = "file"

  /** Use `Scheme.Ftp:Scheme = "ftp"` in the `haxe.io.Scheme` API. */
  var Ftp: Scheme = "ftp"

  /** Use `Scheme.Http:Scheme = "http"` in the `haxe.io.Scheme` API. */
  var Http: Scheme = "http"

  /** Use `Scheme.Https:Scheme = "https"` in the `haxe.io.Scheme` API. */
  var Https: Scheme = "https"

  /** Use `Scheme.MailTo:Scheme = "mailto"` in the `haxe.io.Scheme` API. */
  var MailTo: Scheme = "mailto"

}
