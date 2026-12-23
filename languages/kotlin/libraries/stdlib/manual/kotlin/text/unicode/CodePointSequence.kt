package kotlin.text.unicode

/** A sequence of Unicode code points. */
interface CodePointSequence : Sequence<CodePoint> {
}

/** Returns an Iterator that returns the values from the sequence. */
fun CodePointSequence.iterator(): CodePointIterator
