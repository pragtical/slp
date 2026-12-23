package kotlin.text

/** Performs the given action on each character and returns the char sequence itself afterwards.
 * @see kotlin.text.onEach */
fun <S : CharSequence> S.onEach(action: (Char) -> Unit): S

/** Performs the given action on each character, providing sequential index with the character, and returns the char sequence itself afterwards.
 * @see kotlin.text.onEachIndexed */
fun <S : CharSequence> S.onEachIndexed(action: (index: Int, Char) -> Unit): S
