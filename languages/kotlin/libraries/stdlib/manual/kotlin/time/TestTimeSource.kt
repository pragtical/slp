package kotlin.time

/** A time source that has programmatically updatable readings. It is useful as a predictable source of time in tests. */
class TestTimeSource : AbstractLongTimeSource {
}

/** Advances the current reading value of this time source by the specified duration. */
fun TestTimeSource.plusAssign(duration: Duration): Unit

/** This protected method should be overridden to return the current reading of the time source expressed as a Long number in the unit specified by the unit property. */
fun TestTimeSource.read(): Long

/** Construct `TestTimeSource` with `TestTimeSource()`. */
class TestTimeSource() {
}
