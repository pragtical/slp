import std/xmltree

## A simple XML tree generator.
module xmltree

  ## Creates a new ``XmlNode`` of kind ``xnElement`` with the given `tag`.
  proc newElement*(tag: sink string): XmlNode

  ## Creates a new ``XmlNode`` of kind ``xnText`` with the text `text`.
  proc newText*(text: sink string): XmlNode

  ## Creates a new ``XmlNode`` of kind ``xnVerbatimText`` with the text `text`. **Since**: Version 1.3.
  proc newVerbatimText*(text: sink string): XmlNode

  ## Creates a new ``XmlNode`` of kind ``xnComment`` with the text `comment`.
  proc newComment*(comment: sink string): XmlNode

  ## Creates a new ``XmlNode`` of kind ``xnCData`` with the text `cdata`.
  proc newCData*(cdata: sink string): XmlNode

  ## Creates a new ``XmlNode`` of kind ``xnEntity`` with the text `entity`.
  proc newEntity*(entity: string): XmlNode

  ## Gets the associated text with the node `n`.
  proc text*(n: XmlNode): lent string

  ## Gets the tag name of `n`.
  proc tag*(n: XmlNode): lent string

  ## Returns the underlying 'text' string by reference.
  proc rawText*(n: XmlNode): string

  ## Returns the underlying 'tag' string by reference.
  proc rawTag*(n: XmlNode): string

  ## Gets the inner text of `n`:
  proc innerText*(n: XmlNode): string

  ## Adds the child `son` to `father`. `father` must be of `xnElement` type
  proc add*(father, son: XmlNode)

  ## Adds the children `sons` to `father`. `father` must be of `xnElement` type
  proc add*(father: XmlNode, sons: openArray[XmlNode])

  ## Inserts the child `son` to a given position in `father`.
  proc insert*(father, son: XmlNode, index: int)

  ## Inserts the children openArray[`sons`] to a given position in `father`.
  proc insert*(father: XmlNode, sons: openArray[XmlNode], index: int)

  ## Deletes the `i`'th child of `n`.
  proc delete*(n: XmlNode, i: Natural)

  ## Deletes the items `n[slice]` of `n`.
  proc delete*(n: XmlNode, slice: Slice[int])

  ## Replaces the `i`'th child of `n` with `replacement` openArray.
  proc replace*(n: XmlNode, i: Natural, replacement: openArray[XmlNode])

  ## Deletes the items `n[slice]` of `n`.
  proc replace*(n: XmlNode, slice: Slice[int], replacement: openArray[XmlNode])

  ## Returns the number of `n`'s children.
  proc len*(n: XmlNode): int

  ## Returns `n`'s kind.
  proc kind*(n: XmlNode): XmlNodeKind

  ## Recursively clears all children of an XmlNode.
  proc clear*(n: var XmlNode)

  ## Iterates over all direct children of `n`.
  iterator items*(n: XmlNode): XmlNode

  ## Iterates over all direct children of `n` so that they can be modified.
  iterator mitems*(n: var XmlNode): var XmlNode

  ## Gets the attributes belonging to `n`.
  proc attrs*(n: XmlNode): XmlAttributes

  ## Returns the number of `n`'s attributes.
  proc attrsLen*(n: XmlNode): int

  ## Finds the first attribute of `n` with a name of `name`. Returns "" on failure.
  proc attr*(n: XmlNode, name: string): string

  ## Gets the client data of `n`.
  proc clientData*(n: XmlNode): int

  ## The same as `result.add(escape(s)) <#escape,string>`_, but more efficient.
  proc addEscaped*(result: var string, s: string)

  ## Escapes `s` for inclusion into an XML document.
  proc escape*(s: string): string

  ## Finds the first child element of `n` with a name of `name`. Returns `nil` on failure.
  proc child*(n: XmlNode, name: string): XmlNode

  ## A shortcut version to assign in let blocks.
  proc findAll*(n: XmlNode, tag: string, caseInsensitive = false): seq[XmlNode]
