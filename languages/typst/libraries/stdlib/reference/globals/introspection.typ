/// Create a new counter identified by a key.
#let counter(key) = counter

/// Provides the current location in the document.
/// ```typst
/// #context [
/// I am located at
/// #here().position()
/// ]
/// ```
#let here() = location

/// Determines the location of an element in the document.
/// ```typst
/// #context [
/// Introduction is at: \
/// #locate(<intro>).position()
/// ]
///
/// = Introduction <intro>
/// ```
#let locate(selector) = location

/// Exposes a value to the query system without producing visible content.
/// ```typst
/// // Put metadata somewhere.
/// #metadata("This is a note") <note>
///
/// // And find it from anywhere else.
/// #context {
/// query(<note>).first().value
/// }
/// ```
#let metadata(value) = content

/// Finds elements in the document.
#let query(target) = array

/// Create a new state identified by a key.
#let state(key, init) = state
