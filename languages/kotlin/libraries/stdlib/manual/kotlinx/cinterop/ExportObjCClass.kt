package kotlinx.cinterop

/** Makes Kotlin subclass of Objective-C class visible for runtime lookup after Kotlin main function gets invoked. */
class ExportObjCClass {
}

/** Use `ExportObjCClass.name` to obtain `String`. */
val ExportObjCClass.name: String
