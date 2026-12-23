package kotlin.js

/** Converts the result of RegExp.exec to an array where the first element contains the entire matched text and each subsequent element is the text matched by each capturing parenthesis.
 * @see kotlin.js.asArray */
fun RegExpMatch.asArray(): Array<out String?>

/** Returns the entire text matched by RegExp.exec if the index parameter is 0, or the text matched by the capturing parenthesis at the given index.
 * @see kotlin.js.get */
fun RegExpMatch.get(index: Int): String?

/** Represents the return value of RegExp.exec. */
interface RegExpMatch {
}

/** Use `RegExpMatch.index` to obtain `Int`. */
val RegExpMatch.index: Int

/** Use `RegExpMatch.input` to obtain `String`. */
val RegExpMatch.input: String

/** Use `RegExpMatch.length` to obtain `Int`. */
val RegExpMatch.length: Int
