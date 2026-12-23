/// Reads structured data from a CBOR file.
#let cbor(source) = value

/// Reads structured data from a CSV file.
/// ```typst
/// #let results = csv("example.csv")
///
/// #table(
/// columns: 2,
/// [*Condition*], [*Result*],
/// ..results.flatten(),
/// )
/// ```
#let csv(source, delimiter: delimiter, row-type: row-type) = array

/// Reads structured data from a JSON file.
#let json(source) = value

/// Reads plain text or data from a file.
/// ```typst
/// An example for a HTML file: \
/// #let text = read("example.html")
/// #raw(text, block: true, lang: "html")
///
/// Raw bytes:
/// #read("tiger.jpg", encoding: none)
/// ```
#let read(path, encoding: encoding) = value

/// Reads structured data from a TOML file.
/// ```typst
/// #let details = toml("details.toml")
///
/// Title: #details.title \
/// Version: #details.version \
/// Authors: #(details.authors
/// .join(", ", last: " and "))
/// ```
#let toml(source) = dictionary

/// Reads structured data from an XML file.
#let xml(source) = value

/// Reads structured data from a YAML file.
/// ```typst
/// #let bookshelf(contents) = {
/// for (author, works) in contents {
/// author
/// for work in works [
/// - #work.title (#work.published)
/// ]
/// }
/// }
///
/// #bookshelf(
/// yaml("scifi-authors.yaml")
/// )
/// ```
#let yaml(source) = value
