import std/parsexml

## This module implements a simple high performance `XML`:idx: / `HTML`:idx: parser.
module parsexml

  ## closes the parser `my` and its associated input stream.
  proc close*(my: var XmlParser)

  ## returns the current event type for the XML parser
  proc kind*(my: XmlParser): XmlEventKind

  ## returns the character data for the events: ``xmlCharData``, ``xmlWhitespace``, ``xmlComment``, ``xmlCData``, ``xmlSpecial`` Raises an assertion in debug mode if ``my.kind`` is not one of those events. In release mode, this will not trigger an error but the value returned will not be valid.
  template charData*(my: XmlParser): string

  ## returns the element name for the events: ``xmlElementStart``, ``xmlElementEnd``, ``xmlElementOpen`` Raises an assertion in debug mode if ``my.kind`` is not one of those events. In release mode, this will not trigger an error but the value returned will not be valid.
  template elementName*(my: XmlParser): string

  ## returns the entity name for the event: ``xmlEntity`` Raises an assertion in debug mode if ``my.kind`` is not ``xmlEntity``. In release mode, this will not trigger an error but the value returned will not be valid.
  template entityName*(my: XmlParser): string

  ## returns the attribute key for the event ``xmlAttribute`` Raises an assertion in debug mode if ``my.kind`` is not ``xmlAttribute``. In release mode, this will not trigger an error but the value returned will not be valid.
  template attrKey*(my: XmlParser): string

  ## returns the attribute value for the event ``xmlAttribute`` Raises an assertion in debug mode if ``my.kind`` is not ``xmlAttribute``. In release mode, this will not trigger an error but the value returned will not be valid.
  template attrValue*(my: XmlParser): string

  ## returns the processing instruction name for the event ``xmlPI`` Raises an assertion in debug mode if ``my.kind`` is not ``xmlPI``. In release mode, this will not trigger an error but the value returned will not be valid.
  template piName*(my: XmlParser): string

  ## returns the rest of the processing instruction for the event ``xmlPI`` Raises an assertion in debug mode if ``my.kind`` is not ``xmlPI``. In release mode, this will not trigger an error but the value returned will not be valid.
  template piRest*(my: XmlParser): string

  ## returns the underlying 'data' string by reference. This is only used for speed hacks.
  proc rawData*(my: var XmlParser): lent string

  ## returns the underlying second 'data' string by reference. This is only used for speed hacks.
  proc rawData2*(my: var XmlParser): lent string

  ## get the current column the parser has arrived at.
  proc getColumn*(my: XmlParser): int

  ## get the current line the parser has arrived at.
  proc getLine*(my: XmlParser): int

  ## get the filename of the file that the parser processes.
  proc getFilename*(my: XmlParser): string

  ## returns a helpful error message for the event ``xmlError``
  proc errorMsg*(my: XmlParser): string

  ## returns an error message "<tag> expected" in the same format as the other error messages
  proc errorMsgExpected*(my: XmlParser, tag: string): string

  ## returns an error message with text `msg` in the same format as the other error messages
  proc errorMsg*(my: XmlParser, msg: string): string

  ## retrieves the first/next event. This controls the parser.
  proc next*(my: var XmlParser)
