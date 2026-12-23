import std/htmlparser

## **NOTE**: The behaviour might change in future versions as it is not clear what "*wild* HTML the real world uses" really implies.
module htmlparser

  ## Gets `n`'s tag as a `HtmlTag`.
  proc htmlTag*(n: XmlNode): HtmlTag

  ## Converts `s` to a `HtmlTag`. If `s` is no HTML tag, `tagUnknown` is returned.
  proc htmlTag*(s: string): HtmlTag

  ## converts a Rune to its numeric HTML entity equivalent.
  proc runeToEntity*(rune: Rune): string

  ## Converts an HTML entity name like `&Uuml;` or values like `&#220;` or `&#x000DC;` to its UTF-8 equivalent. Rune(0) is returned if the entity name is unknown.
  proc entityToRune*(entity: string): Rune

  ## Converts an HTML entity name like `&Uuml;` or values like `&#220;` or `&#x000DC;` to its UTF-8 equivalent. "" is returned if the entity name is unknown. The HTML parser already converts entities to UTF-8.
  proc entityToUtf8*(entity: string): string

  ## Parses the HTML from stream `s` and returns a `XmlNode`. All parsing errors are ignored.
  proc parseHtml*(s: Stream): XmlNode

  ## Parses the HTML from string `html` and returns a `XmlNode`. All parsing errors are ignored.
  proc parseHtml*(html: string): XmlNode

  ## Loads and parses HTML from file specified by `path`, and returns a `XmlNode`. Every occurred parsing error is added to the `errors` sequence.
  proc loadHtml*(path: string, errors: var seq[string]): XmlNode

  ## Loads and parses HTML from file specified by `path`, and returns a `XmlNode`. All parsing errors are ignored.
  proc loadHtml*(path: string): XmlNode
