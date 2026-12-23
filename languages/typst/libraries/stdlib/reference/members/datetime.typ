/// Typst operations available through `datetime.`.
#let datetime = (

  /// Returns the current date.
  /// ```typst
  /// Today's date is
  /// #datetime.today().display().
  /// ```
  #let today(offset: offset) = datetime

  /// Displays the datetime in a specified format.
  #let display(pattern) = str

  /// The year if it was specified, or `{none}` for times without a date.
  #let year() = value

  /// The month if it was specified, or `{none}` for times without a date.
  #let month() = value

  /// The weekday (counting Monday as 1) or `{none}` for times without a date.
  #let weekday() = value

  /// The day if it was specified, or `{none}` for times without a date.
  #let day() = value

  /// The hour if it was specified, or `{none}` for dates without a time.
  #let hour() = value

  /// The minute if it was specified, or `{none}` for dates without a time.
  #let minute() = value

  /// The second if it was specified, or `{none}` for dates without a time.
  #let second() = value

  /// The ordinal (day of the year), or `{none}` for times without a date.
  #let ordinal() = value

)
