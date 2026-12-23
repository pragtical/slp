package kotlinx.cinterop

/** Construct `CPrimitiveVar.Type` with `CPrimitiveVar.Type(size: Int)`. */
class CPrimitiveVar.Type(size: Int) {
}

/** Construct `CStructVar.Type` with `CStructVar.Type(size: Long, align: Int)`. */
class CStructVar.Type(size: Long, align: Int) {
}

/** the alignments in bytes that is enough for this data type. It may be greater than actually required for simplicity. */
val CVariable.Type.align: Int

/** the size in bytes of data of this type */
val CVariable.Type.size: Long

/** the size in bytes of data of this type */
class CVariable.Type(size: Long, align: Int) {
}
