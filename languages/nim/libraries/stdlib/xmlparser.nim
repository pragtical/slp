import std/xmlparser

## This module parses an XML document and creates its XML tree representation.
module xmlparser

  ## Parses the XML from stream ``s`` and returns a ``XmlNode``. All parsing errors are turned into an ``XmlError`` exception.
  proc parseXml*(s: Stream, options: set[XmlParseOption] = {reportComments}): XmlNode

  ## Parses the XML from string ``str`` and returns a ``XmlNode``. All parsing errors are turned into an ``XmlError`` exception.
  proc parseXml*(str: string, options: set[XmlParseOption] = {reportComments}): XmlNode

  ## Loads and parses XML from file specified by ``path``, and returns a ``XmlNode``. Every occurred parsing error is added to the ``errors`` sequence.
  proc loadXml*(path: string, errors: var seq[string], options: set[XmlParseOption] = {reportComments}): XmlNode

  ## Loads and parses XML from file specified by ``path``, and returns a ``XmlNode``. All parsing errors are turned into an ``XmlError`` exception.
  proc loadXml*(path: string, options: set[XmlParseOption] = {reportComments}): XmlNode
