/// Typst operations available through `location.`.
#let location = (

  /// Returns the page number for this location.
  /// ```typst
  /// I am located on page
  /// #context here().page()
  /// ```
  #let page() = value

  /// Returns the page numbering pattern of the page at this location. This can be used when displaying the page counter in order to obtain the local numbering. This is useful if you are building custom indices or outlines.
  /// ```typst
  /// >>> #set page(margin: (bottom: 25pt))
  /// #set page(numbering: "1")
  /// #context {
  /// locate(<h>).page-numbering()
  /// }
  ///
  /// #set page(numbering: "i")
  /// = Heading <h>
  /// ```
  #let page-numbering() = value

  /// Returns a dictionary with the page number and the x, y position for this location. The page number starts at one and the coordinates are measured from the top-left of the page (without its @page.bleed[bleed area]).
  /// ```typst
  /// #context here().position()
  /// ```
  #let position() = value

)
