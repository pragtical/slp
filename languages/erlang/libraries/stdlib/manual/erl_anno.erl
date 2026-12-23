-doc """
Erlang/OTP stdlib module. Call its exports as `erl_anno:Function(Args)`.
""".
-module(erl_anno).

  -doc """
  Returns the column of the annotations Anno.
  Types: `Anno :: anno()`.
  """.
  -spec column(Anno) -> column() | undefined.

  -doc """
  Returns the end location of the annotations Anno.
  Types: `Anno :: anno()`.
  """.
  -spec end_location(Anno) -> location() | undefined.

  -doc """
  Returns the filename of the annotations Anno. If there is no filename, undefined is returned.
  Types: `Anno :: anno()`.
  """.
  -spec file(Anno) -> filename() | undefined.

  -doc """
  Returns annotations with representation Term.
  Types: `Term :: anno_term(), Anno :: anno()`.
  """.
  -spec from_term(Term) -> Anno.

  -doc """
  Returns true if annotations Anno is marked as generated. The default is to return false.
  Types: `Anno :: anno()`.
  """.
  -spec generated(Anno) -> generated().

  -doc """
  Returns true if Term is a collection of annotations, otherwise false.
  Types: `Term :: any()`.
  """.
  -spec is_anno(Term) -> boolean().

  -doc """
  Returns the line of the annotations Anno.
  Types: `Anno :: anno()`.
  """.
  -spec line(Anno) -> line().

  -doc """
  Returns the location of the annotations Anno. If there is no location, a zero line number is returned.
  Types: `Anno :: anno()`.
  """.
  -spec location(Anno) -> location().

  -doc """
  Creates a new collection of annotations given a location.
  Types: `Location :: location()`.
  """.
  -spec new(Location) -> anno().

  -doc """
  Modifies the end location of the annotations Anno.
  Types: `Location :: location(), Anno :: anno()`.
  """.
  -spec set_end_location(Location, Anno) -> Anno.

  -doc """
  Modifies the filename of the annotations Anno.
  Types: `File :: filename(), Anno :: anno()`.
  """.
  -spec set_file(File, Anno) -> Anno.

  -doc """
  Modifies the generated marker of the annotations Anno.
  Types: `Generated :: generated(), Anno :: anno()`.
  """.
  -spec set_generated(Generated, Anno) -> Anno.

  -doc """
  Modifies the line of the annotations Anno.
  Types: `Line :: line(), Anno :: anno()`.
  """.
  -spec set_line(Line, Anno) -> Anno.

  -doc """
  Modifies the location of the annotations Anno.
  Types: `Location :: location(), Anno :: anno()`.
  """.
  -spec set_location(Location, Anno) -> Anno.

  -doc """
  Modifies the record marker of the annotations Anno.
  Types: `Record :: record_local(), Anno :: anno()`.
  """.
  -spec set_record(Record, Anno) -> Anno.

  -doc """
  Modifies the text of the annotations Anno.
  Types: `Text :: text(), Anno :: anno()`.
  """.
  -spec set_text(Text, Anno) -> Anno.

  -doc """
  Returns the text of the annotations Anno. If there is no text, undefined is returned.
  Types: `Anno :: anno()`.
  """.
  -spec text(Anno) -> text() | undefined.

  -doc """
  Returns the term representing the annotations Anno.
  Types: `Anno :: anno()`.
  """.
  -spec to_term(Anno) -> anno_term().
