// Package dwarf provides access to DWARF debugging information loaded from executable files, as defined in the DWARF 2.0 Standard at http://dwarfstd.org/doc/dwarf-2.0.0.pdf.
package dwarf // import "debug/dwarf"

// An Attr identifies the attribute type in a DWARF [Entry.Field].
type Attr struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Attr) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Attr) GoString() string

// Reports decode error in `debug/dwarf`. Inspect it with `errors.As` to recover typed failure details.
type DecodeError struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Byte offset of this record or its contents within the enclosing file.
  Offset Offset

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v DecodeError) Error() string

// A Class is the DWARF 4 class of an attribute value.
type Class struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Class) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Class) GoString() string

// Value `0x01` of type `Attr`. Compare against `dwarf.AttrSibling`.
const AttrSibling Attr

// Value `0x02` of type `Attr`. Compare against `dwarf.AttrLocation`.
const AttrLocation Attr

// Value `0x03` of type `Attr`. Compare against `dwarf.AttrName`.
const AttrName Attr

// Value `0x09` of type `Attr`. Compare against `dwarf.AttrOrdering`.
const AttrOrdering Attr

// Value `0x0B` of type `Attr`. Compare against `dwarf.AttrByteSize`.
const AttrByteSize Attr

// Value `0x0C` of type `Attr`. Compare against `dwarf.AttrBitOffset`.
const AttrBitOffset Attr

// Value `0x0D` of type `Attr`. Compare against `dwarf.AttrBitSize`.
const AttrBitSize Attr

// Value `0x10` of type `Attr`. Compare against `dwarf.AttrStmtList`.
const AttrStmtList Attr

// Value `0x11` of type `Attr`. Compare against `dwarf.AttrLowpc`.
const AttrLowpc Attr

// Value `0x12` of type `Attr`. Compare against `dwarf.AttrHighpc`.
const AttrHighpc Attr

// Value `0x13` of type `Attr`. Compare against `dwarf.AttrLanguage`.
const AttrLanguage Attr

// Value `0x15` of type `Attr`. Compare against `dwarf.AttrDiscr`.
const AttrDiscr Attr

// Value `0x16` of type `Attr`. Compare against `dwarf.AttrDiscrValue`.
const AttrDiscrValue Attr

// Value `0x17` of type `Attr`. Compare against `dwarf.AttrVisibility`.
const AttrVisibility Attr

// Value `0x18` of type `Attr`. Compare against `dwarf.AttrImport`.
const AttrImport Attr

// Value `0x19` of type `Attr`. Compare against `dwarf.AttrStringLength`.
const AttrStringLength Attr

// Value `0x1A` of type `Attr`. Compare against `dwarf.AttrCommonRef`.
const AttrCommonRef Attr

// Value `0x1B` of type `Attr`. Compare against `dwarf.AttrCompDir`.
const AttrCompDir Attr

// Value `0x1C` of type `Attr`. Compare against `dwarf.AttrConstValue`.
const AttrConstValue Attr

// Value `0x1D` of type `Attr`. Compare against `dwarf.AttrContainingType`.
const AttrContainingType Attr

// Value `0x1E` of type `Attr`. Compare against `dwarf.AttrDefaultValue`.
const AttrDefaultValue Attr

// Value `0x20` of type `Attr`. Compare against `dwarf.AttrInline`.
const AttrInline Attr

// Value `0x21` of type `Attr`. Compare against `dwarf.AttrIsOptional`.
const AttrIsOptional Attr

// Value `0x22` of type `Attr`. Compare against `dwarf.AttrLowerBound`.
const AttrLowerBound Attr

// Value `0x25` of type `Attr`. Compare against `dwarf.AttrProducer`.
const AttrProducer Attr

// Value `0x27` of type `Attr`. Compare against `dwarf.AttrPrototyped`.
const AttrPrototyped Attr

// Value `0x2A` of type `Attr`. Compare against `dwarf.AttrReturnAddr`.
const AttrReturnAddr Attr

// Value `0x2C` of type `Attr`. Compare against `dwarf.AttrStartScope`.
const AttrStartScope Attr

// Value `0x2E` of type `Attr`. Compare against `dwarf.AttrStrideSize`.
const AttrStrideSize Attr

// Value `0x2F` of type `Attr`. Compare against `dwarf.AttrUpperBound`.
const AttrUpperBound Attr

// Value `0x31` of type `Attr`. Compare against `dwarf.AttrAbstractOrigin`.
const AttrAbstractOrigin Attr

// Value `0x32` of type `Attr`. Compare against `dwarf.AttrAccessibility`.
const AttrAccessibility Attr

// Value `0x33` of type `Attr`. Compare against `dwarf.AttrAddrClass`.
const AttrAddrClass Attr

// Value `0x34` of type `Attr`. Compare against `dwarf.AttrArtificial`.
const AttrArtificial Attr

// Value `0x35` of type `Attr`. Compare against `dwarf.AttrBaseTypes`.
const AttrBaseTypes Attr

// Value `0x36` of type `Attr`. Compare against `dwarf.AttrCalling`.
const AttrCalling Attr

// Value `0x37` of type `Attr`. Compare against `dwarf.AttrCount`.
const AttrCount Attr

// Value `0x38` of type `Attr`. Compare against `dwarf.AttrDataMemberLoc`.
const AttrDataMemberLoc Attr

// Value `0x39` of type `Attr`. Compare against `dwarf.AttrDeclColumn`.
const AttrDeclColumn Attr

// Value `0x3A` of type `Attr`. Compare against `dwarf.AttrDeclFile`.
const AttrDeclFile Attr

// Value `0x3B` of type `Attr`. Compare against `dwarf.AttrDeclLine`.
const AttrDeclLine Attr

// Value `0x3C` of type `Attr`. Compare against `dwarf.AttrDeclaration`.
const AttrDeclaration Attr

// Value `0x3D` of type `Attr`. Compare against `dwarf.AttrDiscrList`.
const AttrDiscrList Attr

// Value `0x3E` of type `Attr`. Compare against `dwarf.AttrEncoding`.
const AttrEncoding Attr

// Value `0x3F` of type `Attr`. Compare against `dwarf.AttrExternal`.
const AttrExternal Attr

// Value `0x40` of type `Attr`. Compare against `dwarf.AttrFrameBase`.
const AttrFrameBase Attr

// Value `0x41` of type `Attr`. Compare against `dwarf.AttrFriend`.
const AttrFriend Attr

// Value `0x42` of type `Attr`. Compare against `dwarf.AttrIdentifierCase`.
const AttrIdentifierCase Attr

// Value `0x43` of type `Attr`. Compare against `dwarf.AttrMacroInfo`.
const AttrMacroInfo Attr

// Value `0x44` of type `Attr`. Compare against `dwarf.AttrNamelistItem`.
const AttrNamelistItem Attr

// Value `0x45` of type `Attr`. Compare against `dwarf.AttrPriority`.
const AttrPriority Attr

// Value `0x46` of type `Attr`. Compare against `dwarf.AttrSegment`.
const AttrSegment Attr

// Value `0x47` of type `Attr`. Compare against `dwarf.AttrSpecification`.
const AttrSpecification Attr

// Value `0x48` of type `Attr`. Compare against `dwarf.AttrStaticLink`.
const AttrStaticLink Attr

// Value `0x49` of type `Attr`. Compare against `dwarf.AttrType`.
const AttrType Attr

// Value `0x4A` of type `Attr`. Compare against `dwarf.AttrUseLocation`.
const AttrUseLocation Attr

// Value `0x4B` of type `Attr`. Compare against `dwarf.AttrVarParam`.
const AttrVarParam Attr

// Value `0x4C` of type `Attr`. Compare against `dwarf.AttrVirtuality`.
const AttrVirtuality Attr

// Value `0x4D` of type `Attr`. Compare against `dwarf.AttrVtableElemLoc`.
const AttrVtableElemLoc Attr

// The following are new in DWARF 3.
const AttrAllocated Attr

// Value `0x4F` of type `Attr`. Compare against `dwarf.AttrAssociated`.
const AttrAssociated Attr

// Value `0x50` of type `Attr`. Compare against `dwarf.AttrDataLocation`.
const AttrDataLocation Attr

// Value `0x51` of type `Attr`. Compare against `dwarf.AttrStride`.
const AttrStride Attr

// Value `0x52` of type `Attr`. Compare against `dwarf.AttrEntrypc`.
const AttrEntrypc Attr

// Value `0x53` of type `Attr`. Compare against `dwarf.AttrUseUTF8`.
const AttrUseUTF8 Attr

// Value `0x54` of type `Attr`. Compare against `dwarf.AttrExtension`.
const AttrExtension Attr

// Value `0x55` of type `Attr`. Compare against `dwarf.AttrRanges`.
const AttrRanges Attr

// Value `0x56` of type `Attr`. Compare against `dwarf.AttrTrampoline`.
const AttrTrampoline Attr

// Value `0x57` of type `Attr`. Compare against `dwarf.AttrCallColumn`.
const AttrCallColumn Attr

// Value `0x58` of type `Attr`. Compare against `dwarf.AttrCallFile`.
const AttrCallFile Attr

// Value `0x59` of type `Attr`. Compare against `dwarf.AttrCallLine`.
const AttrCallLine Attr

// Value `0x5A` of type `Attr`. Compare against `dwarf.AttrDescription`.
const AttrDescription Attr

// Value `0x5B` of type `Attr`. Compare against `dwarf.AttrBinaryScale`.
const AttrBinaryScale Attr

// Value `0x5C` of type `Attr`. Compare against `dwarf.AttrDecimalScale`.
const AttrDecimalScale Attr

// Value `0x5D` of type `Attr`. Compare against `dwarf.AttrSmall`.
const AttrSmall Attr

// Value `0x5E` of type `Attr`. Compare against `dwarf.AttrDecimalSign`.
const AttrDecimalSign Attr

// Value `0x5F` of type `Attr`. Compare against `dwarf.AttrDigitCount`.
const AttrDigitCount Attr

// Value `0x60` of type `Attr`. Compare against `dwarf.AttrPictureString`.
const AttrPictureString Attr

// Value `0x61` of type `Attr`. Compare against `dwarf.AttrMutable`.
const AttrMutable Attr

// Value `0x62` of type `Attr`. Compare against `dwarf.AttrThreadsScaled`.
const AttrThreadsScaled Attr

// Value `0x63` of type `Attr`. Compare against `dwarf.AttrExplicit`.
const AttrExplicit Attr

// Value `0x64` of type `Attr`. Compare against `dwarf.AttrObjectPointer`.
const AttrObjectPointer Attr

// Value `0x65` of type `Attr`. Compare against `dwarf.AttrEndianity`.
const AttrEndianity Attr

// Value `0x66` of type `Attr`. Compare against `dwarf.AttrElemental`.
const AttrElemental Attr

// Value `0x67` of type `Attr`. Compare against `dwarf.AttrPure`.
const AttrPure Attr

// Value `0x68` of type `Attr`. Compare against `dwarf.AttrRecursive`.
const AttrRecursive Attr

// The following are new in DWARF 4.
const AttrSignature Attr

// Value `0x6A` of type `Attr`. Compare against `dwarf.AttrMainSubprogram`.
const AttrMainSubprogram Attr

// Value `0x6B` of type `Attr`. Compare against `dwarf.AttrDataBitOffset`.
const AttrDataBitOffset Attr

// Value `0x6C` of type `Attr`. Compare against `dwarf.AttrConstExpr`.
const AttrConstExpr Attr

// Value `0x6D` of type `Attr`. Compare against `dwarf.AttrEnumClass`.
const AttrEnumClass Attr

// Value `0x6E` of type `Attr`. Compare against `dwarf.AttrLinkageName`.
const AttrLinkageName Attr

// The following are new in DWARF 5.
const AttrStringLengthBitSize Attr

// Value `0x70` of type `Attr`. Compare against `dwarf.AttrStringLengthByteSize`.
const AttrStringLengthByteSize Attr

// Value `0x71` of type `Attr`. Compare against `dwarf.AttrRank`.
const AttrRank Attr

// Value `0x72` of type `Attr`. Compare against `dwarf.AttrStrOffsetsBase`.
const AttrStrOffsetsBase Attr

// Value `0x73` of type `Attr`. Compare against `dwarf.AttrAddrBase`.
const AttrAddrBase Attr

// Value `0x74` of type `Attr`. Compare against `dwarf.AttrRnglistsBase`.
const AttrRnglistsBase Attr

// Value `0x76` of type `Attr`. Compare against `dwarf.AttrDwoName`.
const AttrDwoName Attr

// Value `0x77` of type `Attr`. Compare against `dwarf.AttrReference`.
const AttrReference Attr

// Value `0x78` of type `Attr`. Compare against `dwarf.AttrRvalueReference`.
const AttrRvalueReference Attr

// Value `0x79` of type `Attr`. Compare against `dwarf.AttrMacros`.
const AttrMacros Attr

// Value `0x7A` of type `Attr`. Compare against `dwarf.AttrCallAllCalls`.
const AttrCallAllCalls Attr

// Value `0x7B` of type `Attr`. Compare against `dwarf.AttrCallAllSourceCalls`.
const AttrCallAllSourceCalls Attr

// Value `0x7C` of type `Attr`. Compare against `dwarf.AttrCallAllTailCalls`.
const AttrCallAllTailCalls Attr

// Value `0x7D` of type `Attr`. Compare against `dwarf.AttrCallReturnPC`.
const AttrCallReturnPC Attr

// Value `0x7E` of type `Attr`. Compare against `dwarf.AttrCallValue`.
const AttrCallValue Attr

// Value `0x7F` of type `Attr`. Compare against `dwarf.AttrCallOrigin`.
const AttrCallOrigin Attr

// Value `0x80` of type `Attr`. Compare against `dwarf.AttrCallParameter`.
const AttrCallParameter Attr

// Value `0x81` of type `Attr`. Compare against `dwarf.AttrCallPC`.
const AttrCallPC Attr

// Value `0x82` of type `Attr`. Compare against `dwarf.AttrCallTailCall`.
const AttrCallTailCall Attr

// Value `0x83` of type `Attr`. Compare against `dwarf.AttrCallTarget`.
const AttrCallTarget Attr

// Value `0x84` of type `Attr`. Compare against `dwarf.AttrCallTargetClobbered`.
const AttrCallTargetClobbered Attr

// Value `0x85` of type `Attr`. Compare against `dwarf.AttrCallDataLocation`.
const AttrCallDataLocation Attr

// Value `0x86` of type `Attr`. Compare against `dwarf.AttrCallDataValue`.
const AttrCallDataValue Attr

// Value `0x87` of type `Attr`. Compare against `dwarf.AttrNoreturn`.
const AttrNoreturn Attr

// Value `0x88` of type `Attr`. Compare against `dwarf.AttrAlignment`.
const AttrAlignment Attr

// Value `0x89` of type `Attr`. Compare against `dwarf.AttrExportSymbols`.
const AttrExportSymbols Attr

// Value `0x8A` of type `Attr`. Compare against `dwarf.AttrDeleted`.
const AttrDeleted Attr

// Value `0x8B` of type `Attr`. Compare against `dwarf.AttrDefaulted`.
const AttrDefaulted Attr

// Value `0x8C` of type `Attr`. Compare against `dwarf.AttrLoclistsBase`.
const AttrLoclistsBase Attr

// A Tag is the classification (the type) of an [Entry].
type Tag struct{}

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Tag) GoString() string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Tag) String() string

// Value `0x01` of type `Tag`. Compare against `dwarf.TagArrayType`.
const TagArrayType Tag

// Value `0x02` of type `Tag`. Compare against `dwarf.TagClassType`.
const TagClassType Tag

// Value `0x03` of type `Tag`. Compare against `dwarf.TagEntryPoint`.
const TagEntryPoint Tag

// Value `0x04` of type `Tag`. Compare against `dwarf.TagEnumerationType`.
const TagEnumerationType Tag

// Value `0x05` of type `Tag`. Compare against `dwarf.TagFormalParameter`.
const TagFormalParameter Tag

// Value `0x08` of type `Tag`. Compare against `dwarf.TagImportedDeclaration`.
const TagImportedDeclaration Tag

// Value `0x0A` of type `Tag`. Compare against `dwarf.TagLabel`.
const TagLabel Tag

// Value `0x0B` of type `Tag`. Compare against `dwarf.TagLexDwarfBlock`.
const TagLexDwarfBlock Tag

// Value `0x0D` of type `Tag`. Compare against `dwarf.TagMember`.
const TagMember Tag

// Value `0x0F` of type `Tag`. Compare against `dwarf.TagPointerType`.
const TagPointerType Tag

// Value `0x10` of type `Tag`. Compare against `dwarf.TagReferenceType`.
const TagReferenceType Tag

// Value `0x11` of type `Tag`. Compare against `dwarf.TagCompileUnit`.
const TagCompileUnit Tag

// Value `0x12` of type `Tag`. Compare against `dwarf.TagStringType`.
const TagStringType Tag

// Value `0x13` of type `Tag`. Compare against `dwarf.TagStructType`.
const TagStructType Tag

// Value `0x15` of type `Tag`. Compare against `dwarf.TagSubroutineType`.
const TagSubroutineType Tag

// Value `0x16` of type `Tag`. Compare against `dwarf.TagTypedef`.
const TagTypedef Tag

// Value `0x17` of type `Tag`. Compare against `dwarf.TagUnionType`.
const TagUnionType Tag

// Value `0x18` of type `Tag`. Compare against `dwarf.TagUnspecifiedParameters`.
const TagUnspecifiedParameters Tag

// Value `0x19` of type `Tag`. Compare against `dwarf.TagVariant`.
const TagVariant Tag

// Value `0x1A` of type `Tag`. Compare against `dwarf.TagCommonDwarfBlock`.
const TagCommonDwarfBlock Tag

// Value `0x1B` of type `Tag`. Compare against `dwarf.TagCommonInclusion`.
const TagCommonInclusion Tag

// Value `0x1C` of type `Tag`. Compare against `dwarf.TagInheritance`.
const TagInheritance Tag

// Value `0x1D` of type `Tag`. Compare against `dwarf.TagInlinedSubroutine`.
const TagInlinedSubroutine Tag

// Value `0x1E` of type `Tag`. Compare against `dwarf.TagModule`.
const TagModule Tag

// Value `0x1F` of type `Tag`. Compare against `dwarf.TagPtrToMemberType`.
const TagPtrToMemberType Tag

// Value `0x20` of type `Tag`. Compare against `dwarf.TagSetType`.
const TagSetType Tag

// Value `0x21` of type `Tag`. Compare against `dwarf.TagSubrangeType`.
const TagSubrangeType Tag

// Value `0x22` of type `Tag`. Compare against `dwarf.TagWithStmt`.
const TagWithStmt Tag

// Value `0x23` of type `Tag`. Compare against `dwarf.TagAccessDeclaration`.
const TagAccessDeclaration Tag

// Value `0x24` of type `Tag`. Compare against `dwarf.TagBaseType`.
const TagBaseType Tag

// Value `0x25` of type `Tag`. Compare against `dwarf.TagCatchDwarfBlock`.
const TagCatchDwarfBlock Tag

// Value `0x26` of type `Tag`. Compare against `dwarf.TagConstType`.
const TagConstType Tag

// Value `0x27` of type `Tag`. Compare against `dwarf.TagConstant`.
const TagConstant Tag

// Value `0x28` of type `Tag`. Compare against `dwarf.TagEnumerator`.
const TagEnumerator Tag

// Value `0x29` of type `Tag`. Compare against `dwarf.TagFileType`.
const TagFileType Tag

// Value `0x2A` of type `Tag`. Compare against `dwarf.TagFriend`.
const TagFriend Tag

// Value `0x2B` of type `Tag`. Compare against `dwarf.TagNamelist`.
const TagNamelist Tag

// Value `0x2C` of type `Tag`. Compare against `dwarf.TagNamelistItem`.
const TagNamelistItem Tag

// Value `0x2D` of type `Tag`. Compare against `dwarf.TagPackedType`.
const TagPackedType Tag

// Value `0x2E` of type `Tag`. Compare against `dwarf.TagSubprogram`.
const TagSubprogram Tag

// Value `0x2F` of type `Tag`. Compare against `dwarf.TagTemplateTypeParameter`.
const TagTemplateTypeParameter Tag

// Value `0x30` of type `Tag`. Compare against `dwarf.TagTemplateValueParameter`.
const TagTemplateValueParameter Tag

// Value `0x31` of type `Tag`. Compare against `dwarf.TagThrownType`.
const TagThrownType Tag

// Value `0x32` of type `Tag`. Compare against `dwarf.TagTryDwarfBlock`.
const TagTryDwarfBlock Tag

// Value `0x33` of type `Tag`. Compare against `dwarf.TagVariantPart`.
const TagVariantPart Tag

// Value `0x34` of type `Tag`. Compare against `dwarf.TagVariable`.
const TagVariable Tag

// Value `0x35` of type `Tag`. Compare against `dwarf.TagVolatileType`.
const TagVolatileType Tag

// The following are new in DWARF 3.
const TagDwarfProcedure Tag

// Value `0x37` of type `Tag`. Compare against `dwarf.TagRestrictType`.
const TagRestrictType Tag

// Value `0x38` of type `Tag`. Compare against `dwarf.TagInterfaceType`.
const TagInterfaceType Tag

// Value `0x39` of type `Tag`. Compare against `dwarf.TagNamespace`.
const TagNamespace Tag

// Value `0x3A` of type `Tag`. Compare against `dwarf.TagImportedModule`.
const TagImportedModule Tag

// Value `0x3B` of type `Tag`. Compare against `dwarf.TagUnspecifiedType`.
const TagUnspecifiedType Tag

// Value `0x3C` of type `Tag`. Compare against `dwarf.TagPartialUnit`.
const TagPartialUnit Tag

// Value `0x3D` of type `Tag`. Compare against `dwarf.TagImportedUnit`.
const TagImportedUnit Tag

// Later removed from DWARF.
const TagMutableType Tag

// Value `0x3F` of type `Tag`. Compare against `dwarf.TagCondition`.
const TagCondition Tag

// Value `0x40` of type `Tag`. Compare against `dwarf.TagSharedType`.
const TagSharedType Tag

// The following are new in DWARF 4.
const TagTypeUnit Tag

// Value `0x42` of type `Tag`. Compare against `dwarf.TagRvalueReferenceType`.
const TagRvalueReferenceType Tag

// Value `0x43` of type `Tag`. Compare against `dwarf.TagTemplateAlias`.
const TagTemplateAlias Tag

// The following are new in DWARF 5.
const TagCoarrayType Tag

// Value `0x45` of type `Tag`. Compare against `dwarf.TagGenericSubrange`.
const TagGenericSubrange Tag

// Value `0x46` of type `Tag`. Compare against `dwarf.TagDynamicType`.
const TagDynamicType Tag

// Value `0x47` of type `Tag`. Compare against `dwarf.TagAtomicType`.
const TagAtomicType Tag

// Value `0x48` of type `Tag`. Compare against `dwarf.TagCallSite`.
const TagCallSite Tag

// Value `0x49` of type `Tag`. Compare against `dwarf.TagCallSiteParameter`.
const TagCallSiteParameter Tag

// Value `0x4A` of type `Tag`. Compare against `dwarf.TagSkeletonUnit`.
const TagSkeletonUnit Tag

// Value `0x4B` of type `Tag`. Compare against `dwarf.TagImmutableType`.
const TagImmutableType Tag

// An Entry is a sequence of attribute/value pairs.
type Entry struct{}

  // offset of Entry in DWARF info
  Offset Offset

  // tag (kind of Entry)
  Tag Tag

  // whether Entry is followed by children
  Children bool

  // Field in the DWARF `Entry` record. Inspect this field after decoding the corresponding file entry.
  Field []Field

  // Val returns the value associated with attribute [Attr] in [Entry], or nil if there is no such attribute.
  func (v Entry) Val(a Attr) any

  // AttrField returns the [Field] associated with attribute [Attr] in [Entry], or nil if there is no such attribute.
  func (v Entry) AttrField(a Attr) *Field

// A Field is a single attribute/value pair in an [Entry].
type Field struct{}

  // Attribute in the DWARF `Field` record. Inspect this field after decoding the corresponding file entry.
  Attr Attr

  // Value in the DWARF `Field` record. Inspect this field after decoding the corresponding file entry.
  Val any

  // Class in the DWARF `Field` record. Inspect this field after decoding the corresponding file entry.
  Class Class

// ClassUnknown represents values of unknown DWARF class.
const ClassUnknown Class

// ClassAddress represents values of type uint64 that are addresses on the target machine.
const ClassAddress Class

// ClassBlock represents values of type []byte whose interpretation depends on the attribute.
const ClassBlock Class

// ClassConstant represents values of type int64 that are constants. The interpretation of this constant depends on the attribute.
const ClassConstant Class

// ClassExprLoc represents values of type []byte that contain an encoded DWARF expression or location description.
const ClassExprLoc Class

// ClassFlag represents values of type bool.
const ClassFlag Class

// ClassLinePtr represents values that are an int64 offset into the "line" section.
const ClassLinePtr Class

// ClassLocListPtr represents values that are an int64 offset into the "loclist" section.
const ClassLocListPtr Class

// ClassMacPtr represents values that are an int64 offset into the "mac" section.
const ClassMacPtr Class

// ClassRangeListPtr represents values that are an int64 offset into the "rangelist" section.
const ClassRangeListPtr Class

// ClassReference represents values that are an Offset offset of an Entry in the info section (for use with Reader.Seek). The DWARF specification combines ClassReference and ClassReferenceSig into class "reference".
const ClassReference Class

// ClassReferenceSig represents values that are a uint64 type signature referencing a type Entry.
const ClassReferenceSig Class

// ClassString represents values that are strings. If the compilation unit specifies the AttrUseUTF8 flag (strongly recommended), the string value will be encoded in UTF-8. Otherwise, the encoding is unspecified.
const ClassString Class

// ClassReferenceAlt represents values of type int64 that are an offset into the DWARF "info" section of an alternate object file.
const ClassReferenceAlt Class

// ClassStringAlt represents values of type int64 that are an offset into the DWARF string section of an alternate object file.
const ClassStringAlt Class

// ClassAddrPtr represents values that are an int64 offset into the "addr" section.
const ClassAddrPtr Class

// ClassLocList represents values that are an int64 offset into the "loclists" section.
const ClassLocList Class

// ClassRngList represents values that are a uint64 offset from the base of the "rnglists" section.
const ClassRngList Class

// ClassRngListsPtr represents values that are an int64 offset into the "rnglists" section. These are used as the base for ClassRngList values.
const ClassRngListsPtr Class

// ClassStrOffsetsPtr represents values that are an int64 offset into the "str_offsets" section.
const ClassStrOffsetsPtr Class

// An Offset represents the location of an [Entry] within the DWARF info. (See [Reader.Seek].)
type Offset struct{}

// A Reader allows reading [Entry] structures from a DWARF “info” section. The [Entry] structures are arranged in a tree. The [Reader.Next] function return successive entries from a pre-order traversal of the tree. If an entry has children, its Children field will be true, and the children follow, terminated by an [Entry] with [Tag] 0.
type Reader struct{}

  // AddressSize returns the size in bytes of addresses in the current compilation unit.
  func (v Reader) AddressSize() int

  // ByteOrder returns the byte order in the current compilation unit.
  func (v Reader) ByteOrder() binary.ByteOrder

  // Seek positions the [Reader] at offset off in the encoded entry stream. Offset 0 can be used to denote the first entry.
  func (v Reader) Seek(off Offset)

  // Next reads the next entry from the encoded entry stream. It returns nil, nil when it reaches the end of the section. It returns an error if the current offset is invalid or the data at the offset cannot be decoded as a valid [Entry].
  func (v Reader) Next() (*Entry, error)

  // SkipChildren skips over the child entries associated with the last [Entry] returned by [Reader.Next]. If that [Entry] did not have children or [Reader.Next] has not been called, SkipChildren is a no-op.
  func (v Reader) SkipChildren()

  // SeekPC returns the [Entry] for the compilation unit that includes pc, and positions the reader to read the children of that unit. If pc is not covered by any unit, SeekPC returns [ErrUnknownPC] and the position of the reader is undefined.
  func (v Reader) SeekPC(pc uint64) (*Entry, error)

// Data represents the DWARF debugging information loaded from an executable file (for example, an ELF or Mach-O executable).
type Data struct{}

  // Reader returns a new Reader for [Data]. The reader is positioned at byte offset 0 in the DWARF “info” section.
  func (v Data) Reader() *Reader

  // Ranges returns the PC ranges covered by e, a slice of [low,high) pairs. Only some entry types, such as [TagCompileUnit] or [TagSubprogram], have PC ranges; for others, this will return nil with no error.
  func (v Data) Ranges(e *Entry) ([][2]uint64, error)

  // LineReader returns a new reader for the line table of compilation unit cu, which must be an [Entry] with tag [TagCompileUnit].
  func (v Data) LineReader(cu *Entry) (*LineReader, error)

  // AddTypes will add one .debug_types section to the DWARF data. A typical object with DWARF version 4 debug info will have multiple .debug_types sections. The name is used for error reporting only, and serves to distinguish one .debug_types section from another.
  func (v Data) AddTypes(name string, types []byte) error

  // AddSection adds another DWARF section by name. The name should be a DWARF section name such as ".debug_addr", ".debug_str_offsets", and so forth. This approach is used for new DWARF sections added in DWARF 5 and later.
  func (v Data) AddSection(name string, contents []byte) error

  // Type reads the type at off in the DWARF “info” section.
  func (v Data) Type(off Offset) (Type, error)

// A LineReader reads a sequence of [LineEntry] structures from a DWARF "line" section for a single compilation unit. LineEntries occur in order of increasing PC and each [LineEntry] gives metadata for the instructions from that [LineEntry]'s PC to just before the next [LineEntry]'s PC. The last entry will have the [LineEntry.EndSequence] field set.
type LineReader struct{}

  // Next sets *entry to the next row in this line table and moves to the next row. If there are no more entries and the line table is properly terminated, it returns [io.EOF].
  func (v LineReader) Next(entry *LineEntry) error

  // Tell returns the current position in the line table.
  func (v LineReader) Tell() LineReaderPos

  // Seek restores the line table reader to a position returned by [LineReader.Tell].
  func (v LineReader) Seek(pos LineReaderPos)

  // Reset repositions the line table reader at the beginning of the line table.
  func (v LineReader) Reset()

  // Files returns the file name table of this compilation unit as of the current position in the line table. The file name table may be referenced from attributes in this compilation unit such as [AttrDeclFile].
  func (v LineReader) Files() []*LineFile

  // SeekPC sets *entry to the [LineEntry] that includes pc and positions the reader on the next entry in the line table. If necessary, this will seek backwards to find pc.
  func (v LineReader) SeekPC(pc uint64, entry *LineEntry) error

// A LineEntry is a row in a DWARF line table.
type LineEntry struct{}

  // Address is the program-counter value of a machine instruction generated by the compiler. This LineEntry applies to each instruction from Address to just before the Address of the next LineEntry.
  Address uint64

  // OpIndex is the index of an operation within a VLIW instruction. The index of the first operation is 0. For non-VLIW architectures, it will always be 0. Address and OpIndex together form an operation pointer that can reference any individual operation within the instruction stream.
  OpIndex int

  // File is the source file corresponding to these instructions.
  File *LineFile

  // Line is the source code line number corresponding to these instructions. Lines are numbered beginning at 1. It may be 0 if these instructions cannot be attributed to any source line.
  Line int

  // Column is the column number within the source line of these instructions. Columns are numbered beginning at 1. It may be 0 to indicate the "left edge" of the line.
  Column int

  // IsStmt indicates that Address is a recommended breakpoint location, such as the beginning of a line, statement, or a distinct subpart of a statement.
  IsStmt bool

  // BasicBlock indicates that Address is the beginning of a basic block.
  BasicBlock bool

  // PrologueEnd indicates that Address is one (of possibly many) PCs where execution should be suspended for a breakpoint on entry to the containing function.
  PrologueEnd bool

  // EpilogueBegin indicates that Address is one (of possibly many) PCs where execution should be suspended for a breakpoint on exit from this function.
  EpilogueBegin bool

  // ISA is the instruction set architecture for these instructions. Possible ISA values should be defined by the applicable ABI specification.
  ISA int

  // Discriminator is an arbitrary integer indicating the block to which these instructions belong. It serves to distinguish among multiple blocks that may all have with the same source file, line, and column. Where only one block exists for a given source position, it should be 0.
  Discriminator int

  // EndSequence indicates that Address is the first byte after the end of a sequence of target machine instructions. If it is set, only this and the Address field are meaningful. A line number table may contain information for multiple potentially disjoint instruction sequences. The last entry in a line table should always have EndSequence set.
  EndSequence bool

// A LineFile is a source file referenced by a DWARF line table entry.
type LineFile struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Implementation defined modification time, or 0 if unknown
  Mtime uint64

  // File length, or 0 if unknown
  Length int

// A LineReaderPos represents a position in a line table.
type LineReaderPos struct{}

// ErrUnknownPC is the error returned by LineReader.ScanPC when the seek PC is not covered by any entry in the line table.
var ErrUnknownPC

// New returns a new [Data] object initialized from the given parameters. Rather than calling this function directly, clients should typically use the DWARF method of the File type of the appropriate package [debug/elf], [debug/macho], or [debug/pe].
func New(abbrev, aranges, frame, info, line, pubnames, ranges, str []byte) (*Data, error)

// A Type conventionally represents a pointer to any of the specific Type structures ([CharType], [StructType], etc.).
type Type struct{}

  // Common for `Type`. Returns `*CommonType`.
  func (v Type) Common() *CommonType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Type) String() string

  // Size for `Type`. Returns `int64`.
  func (v Type) Size() int64

// A CommonType holds fields common to multiple types. If a field is not known or not applicable for a given type, the zero value is used.
type CommonType struct{}

  // size of value of this type, in bytes
  ByteSize int64

  // name that can be used to refer to type
  Name string

  // Return the common fields shared by all DWARF type descriptions.
  func (v CommonType) Common() *CommonType

  // Returns `c.ByteSize`.
  func (v CommonType) Size() int64

// A BasicType holds fields common to all basic types.
type BasicType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Bit size in the DWARF `BasicType` record. Inspect this field after decoding the corresponding file entry.
  BitSize int64

  // Bit offset in the DWARF `BasicType` record. Inspect this field after decoding the corresponding file entry.
  BitOffset int64

  // Data bit offset in the DWARF `BasicType` record. Inspect this field after decoding the corresponding file entry.
  DataBitOffset int64

  // Return the common scalar-type metadata, including the storage size and name.
  func (v BasicType) Basic() *BasicType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v BasicType) String() string

// A CharType represents a signed character type.
type CharType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A UcharType represents an unsigned character type.
type UcharType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// An IntType represents a signed integer type.
type IntType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A UintType represents an unsigned integer type.
type UintType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A FloatType represents a floating point type.
type FloatType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A ComplexType represents a complex floating point type.
type ComplexType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A BoolType represents a boolean type.
type BoolType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// An AddrType represents a machine address type.
type AddrType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// An UnspecifiedType represents an implicit, unknown, ambiguous or nonexistent type.
type UnspecifiedType struct{}

  // Embedded field `BasicType`. Access it with `v.BasicType` to select this component explicitly.
  BasicType BasicType

// A QualType represents a type that has the C/C++ "const", "restrict", or "volatile" qualifier.
type QualType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Qual in the DWARF `QualType` record. Inspect this field after decoding the corresponding file entry.
  Qual string

  // Type in the DWARF `QualType` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v QualType) String() string

  // Returns `t.Type.Size()`.
  func (v QualType) Size() int64

// An ArrayType represents a fixed size array type.
type ArrayType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Type in the DWARF `ArrayType` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // if > 0, number of bits to hold each element
  StrideBitSize int64

  // if == -1, an incomplete array, like char x[].
  Count int64

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ArrayType) String() string

  // Size for `ArrayType`. Returns `int64`.
  func (v ArrayType) Size() int64

// A VoidType represents the C void type.
type VoidType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v VoidType) String() string

// A PtrType represents a pointer type.
type PtrType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Type in the DWARF `PtrType` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v PtrType) String() string

// A StructType represents a struct, union, or C++ class type.
type StructType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Struct name in the DWARF `StructType` record. Inspect this field after decoding the corresponding file entry.
  StructName string

  // "struct", "union", or "class".
  Kind string

  // Field in the DWARF `StructType` record. Inspect this field after decoding the corresponding file entry.
  Field []*StructField

  // if true, struct, union, class is declared but not defined
  Incomplete bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v StructType) String() string

  // Defn for `StructType`. Returns `string`.
  func (v StructType) Defn() string

// A StructField represents a field in a struct, union, or C++ class type.
type StructField struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Type in the DWARF `StructField` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Byte offset in the DWARF `StructField` record. Inspect this field after decoding the corresponding file entry.
  ByteOffset int64

  // usually zero; use Type.Size() for normal fields
  ByteSize int64

  // Bit offset in the DWARF `StructField` record. Inspect this field after decoding the corresponding file entry.
  BitOffset int64

  // Data bit offset in the DWARF `StructField` record. Inspect this field after decoding the corresponding file entry.
  DataBitOffset int64

  // zero if not a bit field
  BitSize int64

// An EnumType represents an enumerated type. The only indication of its native integer type is its ByteSize (inside [CommonType]).
type EnumType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Enum name in the DWARF `EnumType` record. Inspect this field after decoding the corresponding file entry.
  EnumName string

  // Value in the DWARF `EnumType` record. Inspect this field after decoding the corresponding file entry.
  Val []*EnumValue

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v EnumType) String() string

// An EnumValue represents a single enumeration value.
type EnumValue struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Value in the DWARF `EnumValue` record. Inspect this field after decoding the corresponding file entry.
  Val int64

// A FuncType represents a function type.
type FuncType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Return type in the DWARF `FuncType` record. Inspect this field after decoding the corresponding file entry.
  ReturnType Type

  // Param type in the DWARF `FuncType` record. Inspect this field after decoding the corresponding file entry.
  ParamType []Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v FuncType) String() string

// A DotDotDotType represents the variadic ... function parameter.
type DotDotDotType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v DotDotDotType) String() string

// A TypedefType represents a named type.
type TypedefType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Type in the DWARF `TypedefType` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v TypedefType) String() string

  // Returns `t.Type.Size()`.
  func (v TypedefType) Size() int64

// An UnsupportedType is a placeholder returned in situations where we encounter a type that isn't supported.
type UnsupportedType struct{}

  // Embedded field `CommonType`. Access it with `v.CommonType` to select this component explicitly.
  CommonType CommonType

  // Tag in the DWARF `UnsupportedType` record. Inspect this field after decoding the corresponding file entry.
  Tag Tag

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v UnsupportedType) String() string
