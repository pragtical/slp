package kotlin.js

/** Exports top-level declaration on JS platform. */
class JsExport {
}

/** This annotation indicates that the exported declaration should be exported as default on the JS platform. */
class JsExport.Default {
}

/** This annotation prevents the annotated member of an exported class from being exported. It is experimental, meaning the restrictions described above are subject to change. */
class JsExport.Ignore {
}
