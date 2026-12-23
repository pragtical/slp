/// Typst operations available through `content.`.
#let content = (

  /// The content's element function. This function can be used to create the element contained in this content. It can be used in set and show rules for the element. Can be compared with global functions to check whether you have a specific kind of element.
  #let func() = element

  /// Whether the content has the specified field.
  #let has(field) = bool

  /// Access the specified field on the content. Returns the default value if the field does not exist or fails with an error if no default value was specified.
  #let at(field, default: default) = value

  /// Returns the fields of this content.
  /// ```typst
  /// #rect(
  /// width: 10cm,
  /// height: 10cm,
  /// ).fields()
  /// ```
  #let fields() = dictionary

  /// The location of the content. This is only available on content returned by @query[query] or provided by a @reference:styling:show-rules[show rule], for other content it will be `{none}`. The resulting location can be used with @counter[counters], @state[state] and @query[queries].
  #let location() = value

)
