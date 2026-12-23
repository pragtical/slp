/// Converts a string or content to lowercase.
/// ```typst
/// #lower("ABC") \
/// #lower[*My Text*] \
/// #lower[already low]
/// ```
#let lower(text) = value

/// Converts a string or content to uppercase.
/// ```typst
/// #upper("abc") \
/// #upper[*my text*] \
/// #upper[ALREADY HIGH]
/// ```
#let upper(text) = value

/// Underlines text.
/// ```typst
/// This is #underline[important].
/// ```
#let underline(stroke: stroke, offset: offset, extent: extent, evade: evade, background: background, body) = content

/// Adds a line over text.
/// ```typst
/// #overline[A line over text.]
/// ```
#let overline(stroke: stroke, offset: offset, extent: extent, evade: evade, background: background, body) = content

/// Strikes through text.
/// ```typst
/// This is #strike[not] relevant.
/// ```
#let strike(stroke: stroke, offset: offset, extent: extent, background: background, body) = content

/// Highlights text with a background color.
/// ```typst
/// This is #highlight[important].
/// ```
#let highlight(fill: fill, stroke: stroke, top-edge: top-edge, bottom-edge: bottom-edge, extent: extent, radius: radius, body) = content

/// Inserts a line break.
/// ```typst
/// *Date:* 26.12.2022 \
/// *Topic:* Infrastructure Test \
/// *Severity:* High \
/// ```
#let linebreak(justify: justify) = content

/// Creates blind text.
/// ```typst
/// = Blind Text
/// #lorem(30)
///
/// = More Blind Text
/// #lorem(15)
/// ```
#let lorem(words) = str

/// Customizes the look and layout of text in a variety of ways.
/// ```typst
/// #set text(18pt)
/// With a set rule.
///
/// #emph(text(blue)[
/// With a function call.
/// ])
/// ```
#let text(body, text) = content

/// Raw text with optional syntax highlighting.
/// ```typst
/// Adding `rbx` to `rcx` gives
/// the desired result.
///
/// What is ```rust fn main()``` in Rust
/// would be ```c int main()``` in C.
///
/// ```
#let raw(text, block: block, lang: lang, align: align, syntaxes: syntaxes, theme: theme, tab-size: tab-size) = content

/// Renders text in subscript.
/// ```typst
/// Revenue#sub[yearly]
/// ```
#let sub(typographic: typographic, baseline: baseline, size: size, body) = content

/// Renders text in superscript.
/// ```typst
/// 1#super[st] try!
/// ```
#let super(typographic: typographic, baseline: baseline, size: size, body) = content

/// Displays text in small capitals.
/// ```typst
/// Hello \
/// #smallcaps[Hello]
/// ```
#let smallcaps(all: all, body) = content

/// A language-aware quote that reacts to its context.
/// ```typst
/// "This is in quotes."
///
/// #set text(lang: "de")
/// "Das ist in Anführungszeichen."
///
/// #set text(lang: "fr")
/// "C'est entre guillemets."
/// ```
#let smartquote(double: double, enabled: enabled, alternative: alternative, quotes: quotes) = content
