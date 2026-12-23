package kotlin

/** This annotation is present on any class file produced by the Kotlin compiler and is read by the compiler and reflection. Parameters have very short JVM names on purpose: these names appear in all generated class files, and we'd like to reduce their size. */
class Metadata {
}

/** Bytecode version had no significant use in Kotlin metadata and it will be removed in a future version. */
val Metadata.bytecodeVersion: IntArray

/** Metadata in a custom format. The format may be different (or even absent) for different kinds. */
val Metadata.data1: Array<String>

/** An addition to data1: array of strings which occur in metadata, written in plain text so that strings already present in the constant pool are reused. These strings may be then indexed in the metadata by an integer index in this array. */
val Metadata.data2: Array<String>

/** An extra int. Bits of this number represent the following flags: */
val Metadata.extraInt: Int

/** An extra string. For a multi-file part class, internal name of the facade class. */
val Metadata.extraString: String

/** A kind of the metadata this annotation encodes. Kotlin compiler recognizes the following kinds: */
val Metadata.kind: Int

/** The version of the metadata provided in the arguments of this annotation. */
val Metadata.metadataVersion: IntArray

/** Fully qualified name of the package this class is located in, from Kotlin's point of view, or empty string if this name does not differ from the JVM's package FQ name. These names can be different in case the JvmPackageName annotation is used. Note that this information is also stored in the corresponding module's .kotlin_module file. */
val Metadata.packageName: String
