<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Build XML incrementally in memory or on a stream. Close each element before
 * flushing the output.
 * @link https://www.php.net/manual/en/class.xmlwriter.php
 */
class XMLWriter
{
    /**
     * End attribute
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.endattribute.php
     */
    public function endAttribute(): bool {}

    /**
     * End current CDATA
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.endcdata.php
     */
    public function endCdata(): bool {}

    /**
     * Create end comment
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.endcomment.php
     */
    public function endComment(): bool {}

    /**
     * End current document
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.enddocument.php
     */
    public function endDocument(): bool {}

    /**
     * End current DTD
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.enddtd.php
     */
    public function endDtd(): bool {}

    /**
     * End current DTD AttList
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.enddtdattlist.php
     */
    public function endDtdAttlist(): bool {}

    /**
     * End current DTD element
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.enddtdelement.php
     */
    public function endDtdElement(): bool {}

    /**
     * End current DTD Entity
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.enddtdentity.php
     */
    public function endDtdEntity(): bool {}

    /**
     * End current element
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.endelement.php
     */
    public function endElement(): bool {}

    /**
     * End current PI
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.endpi.php
     */
    public function endPi(): bool {}

    /**
     * Flush current buffer
     * @param bool $empty Whether to empty the buffer or not. Default is `true`.
     * @return string|int If you opened the writer in memory, this function returns the generated XML
     *     buffer, Else, if using URI, this function will write the buffer and return the number of
     *     written bytes.
     * @link https://www.php.net/manual/en/xmlwriter.flush.php
     */
    public function flush(bool $empty = true): string|int {}

    /**
     * End current element
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.fullendelement.php
     */
    public function fullEndElement(): bool {}

    /**
     * Create new xmlwriter using memory for string output
     * @return bool : Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.openmemory.php
     */
    public function openMemory(): bool {}

    /**
     * Create new xmlwriter using source uri for output
     * @param string $uri The URI of the resource for the output.
     * @return bool : Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.openuri.php
     */
    public function openUri(string $uri): bool {}

    /**
     * Returns current buffer
     * @param bool $flush Whether to flush the output buffer or not. Default is `true`.
     * @return string Returns the current buffer as a string.
     * @link https://www.php.net/manual/en/xmlwriter.outputmemory.php
     */
    public function outputMemory(bool $flush = true): string {}

    /**
     * Toggle indentation on/off
     * @param bool $enable Whether indentation is enabled.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.setindent.php
     */
    public function setIndent(bool $enable): bool {}

    /**
     * Set string used for indenting
     * @param string $indentation The indentation string.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.setindentstring.php
     */
    public function setIndentString(string $indentation): bool {}

    /**
     * Create start attribute
     * @param string $name The attribute name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startattribute.php
     */
    public function startAttribute(string $name): bool {}

    /**
     * Create start namespaced attribute
     * @param ?string $prefix The namespace prefix.
     * @param string $name The attribute name.
     * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
     *     declaration will be omitted.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startattributens.php
     */
    public function startAttributeNs(?string $prefix, string $name, ?string $namespace): bool {}

    /**
     * Create start CDATA tag
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startcdata.php
     */
    public function startCdata(): bool {}

    /**
     * Create start comment
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startcomment.php
     */
    public function startComment(): bool {}

    /**
     * Create document tag
     * @param ?string $version The version number of the document as part of the XML declaration.
     * @param ?string $encoding The encoding of the document as part of the XML declaration.
     * @param ?string $standalone `yes` or `no`.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startdocument.php
     */
    public function startDocument(?string $version = '1.0', ?string $encoding = NULL, ?string $standalone = NULL): bool {}

    /**
     * Create start DTD tag
     * @param string $qualifiedName The qualified name of the document type to create.
     * @param ?string $publicId The external subset public identifier.
     * @param ?string $systemId The external subset system identifier.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startdtd.php
     */
    public function startDtd(string $qualifiedName, ?string $publicId = NULL, ?string $systemId = NULL): bool {}

    /**
     * Create start DTD AttList
     * @param string $name The attribute list name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startdtdattlist.php
     */
    public function startDtdAttlist(string $name): bool {}

    /**
     * Create start DTD element
     * @param string $qualifiedName The qualified name of the document type to create.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startdtdelement.php
     */
    public function startDtdElement(string $qualifiedName): bool {}

    /**
     * Create start DTD Entity
     * @param string $name The name of the entity.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startdtdentity.php
     */
    public function startDtdEntity(string $name, bool $isParam): bool {}

    /**
     * Create start element tag
     * @param string $name The element name.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startelement.php
     */
    public function startElement(string $name): bool {}

    /**
     * Create start namespaced element tag
     * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
     *     omitted.
     * @param string $name The element name.
     * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
     *     declaration will be omitted.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startelementns.php
     */
    public function startElementNs(?string $prefix, string $name, ?string $namespace): bool {}

    /**
     * Create start PI tag
     * @param string $target The target of the processing instruction.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.startpi.php
     */
    public function startPi(string $target): bool {}

    /**
     * Write text
     * @param string $content The contents of the text. The characters `<`, `>`, `&` and `"` are
     *     written as entity references (i.e. `&lt;`, `&gt;`, `&amp;` and `&quot;`, respectively). All
     *     other characters including `'` are written literally.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.text.php
     */
    public function text(string $content): bool {}

    /**
     * Create new `XMLWriter` using memory for string output
     * @return static Returns an `XMLWriter`.
     * @link https://www.php.net/manual/en/xmlwriter.tomemory.php
     */
    public static function toMemory(): static {}

    /**
     * Create new `XMLWriter` using a stream for output
     * @param mixed $stream The stream to use for output.
     * @return static Returns an `XMLWriter`.
     * @link https://www.php.net/manual/en/xmlwriter.tostream.php
     */
    public static function toStream($stream): static {}

    /**
     * Create new `XMLWriter` using a URI for output
     * @return static Returns an `XMLWriter`.
     * @link https://www.php.net/manual/en/xmlwriter.touri.php
     */
    public static function toUri(string $uri): static {}

    /**
     * Write full attribute
     * @param string $name The name of the attribute.
     * @param string $value The value of the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writeattribute.php
     */
    public function writeAttribute(string $name, string $value): bool {}

    /**
     * Write full namespaced attribute
     * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
     *     omitted.
     * @param string $name The attribute name.
     * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
     *     declaration will be omitted.
     * @param string $value The attribute value.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writeattributens.php
     */
    public function writeAttributeNs(?string $prefix, string $name, ?string $namespace, string $value): bool {}

    /**
     * Write full CDATA tag
     * @param string $content The contents of the CDATA.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writecdata.php
     */
    public function writeCdata(string $content): bool {}

    /**
     * Write full comment tag
     * @param string $content The contents of the comment.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writecomment.php
     */
    public function writeComment(string $content): bool {}

    /**
     * Write full DTD tag
     * @param string $name The DTD name.
     * @param ?string $publicId The external subset public identifier.
     * @param ?string $systemId The external subset system identifier.
     * @param ?string $content The content of the DTD.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writedtd.php
     */
    public function writeDtd(string $name, ?string $publicId = NULL, ?string $systemId = NULL, ?string $content = NULL): bool {}

    /**
     * Write full DTD AttList tag
     * @param string $name The name of the DTD attribute list.
     * @param string $content The content of the DTD attribute list.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writedtdattlist.php
     */
    public function writeDtdAttlist(string $name, string $content): bool {}

    /**
     * Write full DTD element tag
     * @param string $name The name of the DTD element.
     * @param string $content The content of the element.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writedtdelement.php
     */
    public function writeDtdElement(string $name, string $content): bool {}

    /**
     * Write full DTD Entity tag
     * @param string $name The name of the entity.
     * @param string $content The content of the entity.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writedtdentity.php
     */
    public function writeDtdEntity(string $name, string $content, bool $isParam = false, ?string $publicId = NULL, ?string $systemId = NULL, ?string $notationData = NULL): bool {}

    /**
     * Write full element tag
     * @param string $name The element name.
     * @param ?string $content The element contents.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writeelement.php
     */
    public function writeElement(string $name, ?string $content = NULL): bool {}

    /**
     * Write full namespaced element tag
     * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
     *     omitted.
     * @param string $name The element name.
     * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
     *     declaration will be omitted.
     * @param ?string $content The element contents.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writeelementns.php
     */
    public function writeElementNs(?string $prefix, string $name, ?string $namespace, ?string $content = NULL): bool {}

    /**
     * Writes a PI
     * @param string $target The target of the processing instruction.
     * @param string $content The content of the processing instruction.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writepi.php
     */
    public function writePi(string $target, string $content): bool {}

    /**
     * Write a raw XML text
     * @param string $content The text string to write.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/xmlwriter.writeraw.php
     */
    public function writeRaw(string $content): bool {}
}

/**
 * End attribute
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.endattribute.php
 */
function xmlwriter_end_attribute(XMLWriter $writer): bool {}

/**
 * End current CDATA
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.endcdata.php
 */
function xmlwriter_end_cdata(XMLWriter $writer): bool {}

/**
 * Create end comment
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.endcomment.php
 */
function xmlwriter_end_comment(XMLWriter $writer): bool {}

/**
 * End current document
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.enddocument.php
 */
function xmlwriter_end_document(XMLWriter $writer): bool {}

/**
 * End current DTD
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.enddtd.php
 */
function xmlwriter_end_dtd(XMLWriter $writer): bool {}

/**
 * End current DTD AttList
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.enddtdattlist.php
 */
function xmlwriter_end_dtd_attlist(XMLWriter $writer): bool {}

/**
 * End current DTD element
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.enddtdelement.php
 */
function xmlwriter_end_dtd_element(XMLWriter $writer): bool {}

/**
 * End current DTD Entity
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.enddtdentity.php
 */
function xmlwriter_end_dtd_entity(XMLWriter $writer): bool {}

/**
 * End current element
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.endelement.php
 */
function xmlwriter_end_element(XMLWriter $writer): bool {}

/**
 * End current PI
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.endpi.php
 */
function xmlwriter_end_pi(XMLWriter $writer): bool {}

/**
 * Flush current buffer
 * @param bool $empty Whether to empty the buffer or not. Default is `true`.
 * @return string|int If you opened the writer in memory, this function returns the generated XML
 *     buffer, Else, if using URI, this function will write the buffer and return the number of
 *     written bytes.
 * @link https://www.php.net/manual/en/xmlwriter.flush.php
 */
function xmlwriter_flush(XMLWriter $writer, bool $empty = true): string|int {}

/**
 * End current element
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.fullendelement.php
 */
function xmlwriter_full_end_element(XMLWriter $writer): bool {}

/**
 * Create new xmlwriter using memory for string output
 * @return XMLWriter|false : Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.openmemory.php
 */
function xmlwriter_open_memory(): XMLWriter|false {}

/**
 * Create new xmlwriter using source uri for output
 * @param string $uri The URI of the resource for the output.
 * @return XMLWriter|false : Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.openuri.php
 */
function xmlwriter_open_uri(string $uri): XMLWriter|false {}

/**
 * Returns current buffer
 * @param bool $flush Whether to flush the output buffer or not. Default is `true`.
 * @return string Returns the current buffer as a string.
 * @link https://www.php.net/manual/en/xmlwriter.outputmemory.php
 */
function xmlwriter_output_memory(XMLWriter $writer, bool $flush = true): string {}

/**
 * Toggle indentation on/off
 * @param bool $enable Whether indentation is enabled.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.setindent.php
 */
function xmlwriter_set_indent(XMLWriter $writer, bool $enable): bool {}

/**
 * Set string used for indenting
 * @param string $indentation The indentation string.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.setindentstring.php
 */
function xmlwriter_set_indent_string(XMLWriter $writer, string $indentation): bool {}

/**
 * Create start attribute
 * @param string $name The attribute name.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startattribute.php
 */
function xmlwriter_start_attribute(XMLWriter $writer, string $name): bool {}

/**
 * Create start namespaced attribute
 * @param ?string $prefix The namespace prefix.
 * @param string $name The attribute name.
 * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
 *     declaration will be omitted.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startattributens.php
 */
function xmlwriter_start_attribute_ns(XMLWriter $writer, ?string $prefix, string $name, ?string $namespace): bool {}

/**
 * Create start CDATA tag
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startcdata.php
 */
function xmlwriter_start_cdata(XMLWriter $writer): bool {}

/**
 * Create start comment
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startcomment.php
 */
function xmlwriter_start_comment(XMLWriter $writer): bool {}

/**
 * Create document tag
 * @param ?string $version The version number of the document as part of the XML declaration.
 * @param ?string $encoding The encoding of the document as part of the XML declaration.
 * @param ?string $standalone `yes` or `no`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startdocument.php
 */
function xmlwriter_start_document(XMLWriter $writer, ?string $version = '1.0', ?string $encoding = NULL, ?string $standalone = NULL): bool {}

/**
 * Create start DTD tag
 * @param string $qualifiedName The qualified name of the document type to create.
 * @param ?string $publicId The external subset public identifier.
 * @param ?string $systemId The external subset system identifier.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startdtd.php
 */
function xmlwriter_start_dtd(XMLWriter $writer, string $qualifiedName, ?string $publicId = NULL, ?string $systemId = NULL): bool {}

/**
 * Create start DTD AttList
 * @param string $name The attribute list name.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startdtdattlist.php
 */
function xmlwriter_start_dtd_attlist(XMLWriter $writer, string $name): bool {}

/**
 * Create start DTD element
 * @param string $qualifiedName The qualified name of the document type to create.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startdtdelement.php
 */
function xmlwriter_start_dtd_element(XMLWriter $writer, string $qualifiedName): bool {}

/**
 * Create start DTD Entity
 * @param string $name The name of the entity.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startdtdentity.php
 */
function xmlwriter_start_dtd_entity(XMLWriter $writer, string $name, bool $isParam): bool {}

/**
 * Create start element tag
 * @param string $name The element name.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startelement.php
 */
function xmlwriter_start_element(XMLWriter $writer, string $name): bool {}

/**
 * Create start namespaced element tag
 * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
 *     omitted.
 * @param string $name The element name.
 * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
 *     declaration will be omitted.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startelementns.php
 */
function xmlwriter_start_element_ns(XMLWriter $writer, ?string $prefix, string $name, ?string $namespace): bool {}

/**
 * Create start PI tag
 * @param string $target The target of the processing instruction.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.startpi.php
 */
function xmlwriter_start_pi(XMLWriter $writer, string $target): bool {}

/**
 * Write text
 * @param string $content The contents of the text. The characters `<`, `>`, `&` and `"` are
 *     written as entity references (i.e. `&lt;`, `&gt;`, `&amp;` and `&quot;`, respectively). All
 *     other characters including `'` are written literally.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.text.php
 */
function xmlwriter_text(XMLWriter $writer, string $content): bool {}

/**
 * Write full attribute
 * @param string $name The name of the attribute.
 * @param string $value The value of the attribute.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writeattribute.php
 */
function xmlwriter_write_attribute(XMLWriter $writer, string $name, string $value): bool {}

/**
 * Write full namespaced attribute
 * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
 *     omitted.
 * @param string $name The attribute name.
 * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
 *     declaration will be omitted.
 * @param string $value The attribute value.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writeattributens.php
 */
function xmlwriter_write_attribute_ns(XMLWriter $writer, ?string $prefix, string $name, ?string $namespace, string $value): bool {}

/**
 * Write full CDATA tag
 * @param string $content The contents of the CDATA.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writecdata.php
 */
function xmlwriter_write_cdata(XMLWriter $writer, string $content): bool {}

/**
 * Write full comment tag
 * @param string $content The contents of the comment.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writecomment.php
 */
function xmlwriter_write_comment(XMLWriter $writer, string $content): bool {}

/**
 * Write full DTD tag
 * @param string $name The DTD name.
 * @param ?string $publicId The external subset public identifier.
 * @param ?string $systemId The external subset system identifier.
 * @param ?string $content The content of the DTD.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writedtd.php
 */
function xmlwriter_write_dtd(XMLWriter $writer, string $name, ?string $publicId = NULL, ?string $systemId = NULL, ?string $content = NULL): bool {}

/**
 * Write full DTD AttList tag
 * @param string $name The name of the DTD attribute list.
 * @param string $content The content of the DTD attribute list.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writedtdattlist.php
 */
function xmlwriter_write_dtd_attlist(XMLWriter $writer, string $name, string $content): bool {}

/**
 * Write full DTD element tag
 * @param string $name The name of the DTD element.
 * @param string $content The content of the element.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writedtdelement.php
 */
function xmlwriter_write_dtd_element(XMLWriter $writer, string $name, string $content): bool {}

/**
 * Write full DTD Entity tag
 * @param string $name The name of the entity.
 * @param string $content The content of the entity.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writedtdentity.php
 */
function xmlwriter_write_dtd_entity(XMLWriter $writer, string $name, string $content, bool $isParam = false, ?string $publicId = NULL, ?string $systemId = NULL, ?string $notationData = NULL): bool {}

/**
 * Write full element tag
 * @param string $name The element name.
 * @param ?string $content The element contents.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writeelement.php
 */
function xmlwriter_write_element(XMLWriter $writer, string $name, ?string $content = NULL): bool {}

/**
 * Write full namespaced element tag
 * @param ?string $prefix The namespace prefix. If `prefix` is `null`, the namespace will be
 *     omitted.
 * @param string $name The element name.
 * @param ?string $namespace The namespace URI. If `namespace` is `null`, the namespace
 *     declaration will be omitted.
 * @param ?string $content The element contents.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writeelementns.php
 */
function xmlwriter_write_element_ns(XMLWriter $writer, ?string $prefix, string $name, ?string $namespace, ?string $content = NULL): bool {}

/**
 * Writes a PI
 * @param string $target The target of the processing instruction.
 * @param string $content The content of the processing instruction.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writepi.php
 */
function xmlwriter_write_pi(XMLWriter $writer, string $target, string $content): bool {}

/**
 * Write a raw XML text
 * @param string $content The text string to write.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/xmlwriter.writeraw.php
 */
function xmlwriter_write_raw(XMLWriter $writer, string $content): bool {}
