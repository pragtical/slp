-doc """
Erlang/OTP stdlib module. Call its exports as `string:Function(Args)`.
""".
-module(string).

  -doc """
  Converts String to a case-agnostic comparable string. Function casefold/1 is preferred over lowercase/1 when two strings are to be compared for equality. See also equal/4.
  """.
  -spec casefold(String :: unicode:chardata()) -> unicode:chardata().

  -doc """
  Equivalent to centre(String, Number, $ ).
  Types: `String :: string(), Centered :: string(), Number :: non_neg_integer()`.
  """.
  -spec centre(String, Number) -> Centered.

  -doc """
  Returns a string, where String is centered in the string and surrounded by blanks or Character. The resulting string has length Number.
  Types: `String :: string(), Centered :: string(), Number :: non_neg_integer(), Character :: char()`.
  """.
  -spec centre(String, Number, Character) -> Centered.

  -doc """
  Equivalent to chars(Character, Number, []).
  Types: `Character :: char(), Number :: non_neg_integer(), String :: string()`.
  """.
  -spec chars(Character, Number) -> String.

  -doc """
  Returns a string consisting of Number characters Character. Optionally, the string can end with string Tail.
  Types: `Character :: char(), Number :: non_neg_integer(), Tail :: string(), String :: string()`.
  """.
  -spec chars(Character, Number, Tail) -> String.

  -doc """
  Returns a string where any trailing \n or \r\n have been removed from String.
  """.
  -spec chomp(String :: unicode:chardata()) -> unicode:chardata().

  -doc """
  Returns the index of the first occurrence of Character in String. Returns 0 if Character does not occur.
  Types: `String :: string(), Character :: char(), Index :: non_neg_integer()`.
  """.
  -spec chr(String, Character) -> Index.

  -doc """
  Concatenates String1 and String2 to form a new string String3, which is returned.
  Types: `String1 :: string(), String2 :: string(), String3 :: string()`.
  """.
  -spec concat(String1, String2) -> String3.

  -doc """
  Returns a string containing String repeated Number times.
  Types: `String :: string(), Copies :: string(), Number :: non_neg_integer()`.
  """.
  -spec copies(String, Number) -> Copies.

  -doc """
  Returns the length of the maximum initial segment of String, which consists entirely of characters not from Chars.
  Types: `String :: string(), Chars :: string(), Length :: non_neg_integer()`.
  """.
  -spec cspan(String, Chars) -> Length.

  -doc """
  Equivalent to equal(A, B, true).
  Types: `A :: unicode:chardata(), B :: unicode:chardata()`.
  """.
  -spec equal(A, B) -> boolean().

  -doc """
  Equivalent to equal(A, B, IgnoreCase, none).
  Types: `A :: unicode:chardata(), B :: unicode:chardata(), IgnoreCase :: boolean()`.
  """.
  -spec equal(A, B, IgnoreCase) -> boolean().

  -doc """
  Returns true if A and B are equal, otherwise false.
  Types: `A :: unicode:chardata(), B :: unicode:chardata(), IgnoreCase :: boolean(), Norm :: none | nfc | nfd | nfkc | nfkd`.
  """.
  -spec equal(A, B, IgnoreCase, Norm) -> boolean().

  -doc """
  Equivalent to find(String, SearchPattern, leading).
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata()`.
  """.
  -spec find(String, SearchPattern) -> unicode:chardata() | nomatch.

  -doc """
  Removes anything before SearchPattern in String and returns the remainder of the string or nomatch if SearchPattern is not found. Dir, which can be leading or trailing, indicates from which direction characters are to be searched.
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata(), Dir :: direction()`.
  """.
  -spec find(String, SearchPattern, Dir) -> unicode:chardata() | nomatch.

  -doc """
  Returns true if String is the empty string, otherwise false.
  """.
  -spec is_empty(String :: unicode:chardata()) -> boolean().

  -doc """
  Returns a float between +0.0 and 1.0 representing the Jaro similarity between the given strings. Strings with a higher similarity will score closer to 1.0, with +0.0 meaning no similarity and 1.0 meaning an exact match.
  Types: `String1 :: unicode:chardata(), String2 :: unicode:chardata(), Similarity :: float()`.
  """.
  -spec jaro_similarity(String1, String2) -> Similarity.

  -doc """
  Returns a string with the elements of StringList separated by the string in Separator.
  Types: `StringList :: [string()], Separator :: string(), String :: string()`.
  """.
  -spec join(StringList, Separator) -> String.

  -doc """
  Equivalent to left(String, Number, $ ).
  Types: `String :: string(), Left :: string(), Number :: non_neg_integer()`.
  """.
  -spec left(String, Number) -> Left.

  -doc """
  Returns String with the length adjusted in accordance with Number. The left margin is fixed. If length(String) < Number, then String is padded with blanks or Characters.
  Types: `String :: string(), Left :: string(), Number :: non_neg_integer(), Character :: char()`.
  """.
  -spec left(String, Number, Character) -> Left.

  -doc """
  Returns the number of characters in String.
  Types: `String :: string(), Length :: non_neg_integer()`.
  """.
  -spec len(String) -> Length.

  -doc """
  Returns the number of grapheme clusters in String.
  """.
  -spec length(String :: unicode:chardata()) -> non_neg_integer().

  -doc """
  Returns a list of lexemes in String, separated by the grapheme clusters in SeparatorList.
  """.
  -spec lexemes(String :: unicode:chardata(), SeparatorList :: [grapheme_cluster()]) -> [unicode:chardata()].

  -doc """
  Converts String to lowercase.
  """.
  -spec lowercase(String :: unicode:chardata()) -> unicode:chardata().

  -doc """
  Returns the first codepoint in String and the rest of String in the tail. Returns an empty list if String is empty or an {error, String} tuple if the next byte is invalid.
  """.
  -spec next_codepoint(String :: unicode:chardata()) -> maybe_improper_list(char(), unicode:chardata()) | {error, unicode:chardata()}.

  -doc """
  Returns the first grapheme cluster in String and the rest of String in the tail. Returns an empty list if String is empty or an {error, String} tuple if the next byte is invalid.
  """.
  -spec next_grapheme(String :: unicode:chardata()) -> maybe_improper_list(grapheme_cluster(), unicode:chardata()) | {error, unicode:chardata()}.

  -doc """
  Returns lexeme number N in String, where lexemes are separated by the grapheme clusters in SeparatorList.
  Types: `String :: unicode:chardata(), N :: non_neg_integer(), SeparatorList :: [grapheme_cluster()]`.
  """.
  -spec nth_lexeme(String, N, SeparatorList) -> unicode:chardata().

  -doc """
  Equivalent to pad(String, Length, trailing).
  Types: `String :: unicode:chardata(), Length :: integer()`.
  """.
  -spec pad(String, Length) -> unicode:charlist().

  -doc """
  Equivalent to pad(String, Length, Dir, $ ).
  Types: `String :: unicode:chardata(), Length :: integer(), Dir :: direction() | both`.
  """.
  -spec pad(String, Length, Dir) -> unicode:charlist().

  -doc """
  Pads String to Length with grapheme cluster Char. Dir, which can be leading, trailing, or both, indicates where the padding should be added.
  Types: `String :: unicode:chardata(), Length :: integer(), Dir :: direction() | both, Char :: grapheme_cluster()`.
  """.
  -spec pad(String, Length, Dir, Char) -> unicode:charlist().

  -doc """
  If Prefix is the prefix of String, removes it and returns the remainder of String, otherwise returns nomatch.
  """.
  -spec prefix(String :: unicode:chardata(), Prefix :: unicode:chardata()) -> nomatch | unicode:chardata().

  -doc """
  Returns the index of the last occurrence of Character in String. Returns 0 if Character does not occur.
  Types: `String :: string(), Character :: char(), Index :: non_neg_integer()`.
  """.
  -spec rchr(String, Character) -> Index.

  -doc """
  Equivalent to replace(String, SearchPattern, Replacement, leading).
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata(), Replacement :: unicode:chardata()`.
  """.
  -spec replace(String, SearchPattern, Replacement) -> [unicode:chardata()].

  -doc """
  Replaces SearchPattern in String with Replacement. Where, indicates whether the leading, the trailing or all encounters of SearchPattern are to be replaced.
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata(), Replacement :: unicode:chardata(), Where :: direction() | all`.
  """.
  -spec replace(String, SearchPattern, Replacement, Where) -> [unicode:chardata()].

  -doc """
  Returns the reverse list of the grapheme clusters in String.
  """.
  -spec reverse(String :: unicode:chardata()) -> [grapheme_cluster()].

  -doc """
  Equivalent to right(String, Number, $ ).
  Types: `String :: string(), Right :: string(), Number :: non_neg_integer()`.
  """.
  -spec right(String, Number) -> Right.

  -doc """
  Returns String with the length adjusted in accordance with Number. The right margin is fixed. If the length of (String) < Number, then String is padded with blanks or Characters.
  Types: `String :: string(), Right :: string(), Number :: non_neg_integer(), Character :: char()`.
  """.
  -spec right(String, Number, Character) -> Right.

  -doc """
  Returns the position where the last occurrence of SubString begins in String. Returns 0 if SubString does not exist in String.
  Types: `String :: string(), SubString :: string(), Index :: non_neg_integer()`.
  """.
  -spec rstr(String, SubString) -> Index.

  -doc """
  Equivalent to slice(String, Start, infinity).
  Types: `String :: unicode:chardata(), Start :: non_neg_integer(), Slice :: unicode:chardata()`.
  """.
  -spec slice(String, Start) -> Slice.

  -doc """
  Returns a substring of String of at most Length grapheme clusters, starting at position Start.
  Types: `String :: unicode:chardata(), Start :: non_neg_integer(), Length :: infinity | non_neg_integer(), Slice :: unicode:chardata()`.
  """.
  -spec slice(String, Start, Length) -> Slice.

  -doc """
  Returns the length of the maximum initial segment of String, which consists entirely of characters from Chars.
  Types: `String :: string(), Chars :: string(), Length :: non_neg_integer()`.
  """.
  -spec span(String, Chars) -> Length.

  -doc """
  Equivalent to split(String, SearchPattern, leading).
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata()`.
  """.
  -spec split(String, SearchPattern) -> [unicode:chardata()].

  -doc """
  Splits String where SearchPattern is encountered and return the remaining parts. Where, default leading, indicates whether the leading, the trailing or all encounters of SearchPattern will split String.
  Types: `String :: unicode:chardata(), SearchPattern :: unicode:chardata(), Where :: direction() | all`.
  """.
  -spec split(String, SearchPattern, Where) -> [unicode:chardata()].

  -doc """
  Returns the position where the first occurrence of SubString begins in String. Returns 0 if SubString does not exist in String.
  Types: `String :: string(), SubString :: string(), Index :: non_neg_integer()`.
  """.
  -spec str(String, SubString) -> Index.

  -doc """
  Equivalent to strip(String, both).
  """.
  -spec strip(string()) -> string().

  -doc """
  Equivalent to strip(String, Direction, $ ).
  Types: `String :: string(), Stripped :: string(), Direction :: left | right | both`.
  """.
  -spec strip(String, Direction) -> Stripped.

  -doc """
  Returns a string, where leading or trailing, or both, blanks or a number of Character have been removed.
  Types: `String :: string(), Stripped :: string(), Direction :: left | right | both, Character :: char()`.
  """.
  -spec strip(String, Direction, Character) -> Stripped.

  -doc """
  Equivalent to sub_string(String, Start, string:length(String)).
  Types: `String :: string(), SubString :: string(), Start :: pos_integer()`.
  """.
  -spec sub_string(String, Start) -> SubString.

  -doc """
  Returns a substring of String, starting at position Start to the end of the string, or to and including position Stop.
  Types: `String :: string(), SubString :: string(), Start :: pos_integer(), Stop :: pos_integer()`.
  """.
  -spec sub_string(String, Start, Stop) -> SubString.

  -doc """
  Equivalent to sub_word(String, Number, $ ).
  Types: `String :: string(), Word :: string(), Number :: integer()`.
  """.
  -spec sub_word(String, Number) -> Word.

  -doc """
  Returns the word in position Number of String. Words are separated by blanks or Characters.
  Types: `String :: string(), Word :: string(), Number :: integer(), Character :: char()`.
  """.
  -spec sub_word(String, Number, Character) -> Word.

  -doc """
  Equivalent to substr(String, Start, string:length(String) - Start).
  Types: `String :: string(), SubString :: string(), Start :: pos_integer()`.
  """.
  -spec substr(String, Start) -> SubString.

  -doc """
  Returns a substring of String, starting at position Start, and ending at the end of the string or at length Length.
  Types: `String :: string(), SubString :: string(), Start :: pos_integer(), Length :: non_neg_integer()`.
  """.
  -spec substr(String, Start, Length) -> SubString.

  -doc """
  Equivalent to take(String, Characters, false).
  Types: `String :: unicode:chardata(), Characters :: [grapheme_cluster()], Leading :: unicode:chardata(), Trailing :: unicode:chardata()`.
  """.
  -spec take(String, Characters) -> {Leading, Trailing}.

  -doc """
  Equivalent to take(String, Characters, Complement, leading).
  Types: `String :: unicode:chardata(), Characters :: [grapheme_cluster()], Complement :: boolean(), Leading :: unicode:chardata(), Trailing :: unicode:chardata()`.
  """.
  -spec take(String, Characters, Complement) -> {Leading, Trailing}.

  -doc """
  Takes characters from String as long as the characters are members of set Characters or the complement of set Characters. Dir, which can be leading or trailing, indicates from which direction characters are to be taken.
  Types: `String :: unicode:chardata(), Characters :: [grapheme_cluster()], Complement :: boolean(), Dir :: direction(), Leading :: unicode:chardata(), Trailing :: unicode:chardata()`.
  """.
  -spec take(String, Characters, Complement, Dir) -> {Leading, Trailing}.

  -doc """
  Converts String to titlecase.
  """.
  -spec titlecase(String :: unicode:chardata()) -> unicode:chardata().

  -doc """
  Argument String is expected to start with a valid text represented float (the digits are ASCII values). Remaining characters in the string after the float are returned in Rest.
  Types: `String :: unicode:chardata(), Float :: float(), Rest :: unicode:chardata(), Reason :: no_float | badarg`.
  """.
  -spec to_float(String) -> {Float, Rest} | {error, Reason}.

  -doc """
  Converts String to a list of grapheme clusters.
  """.
  -spec to_graphemes(String :: unicode:chardata()) -> [grapheme_cluster()].

  -doc """
  Argument String is expected to start with a valid text represented integer (the digits are ASCII values). Remaining characters in the string after the integer are returned in Rest.
  Types: `String :: unicode:chardata(), Int :: integer(), Rest :: unicode:chardata(), Reason :: no_integer | badarg`.
  """.
  -spec to_integer(String) -> {Int, Rest} | {error, Reason}.

  -doc """
  The specified string or character is case-converted. Notice that the supported character set is ISO/IEC 8859-1 (also called Latin 1); all values outside this set are unchanged.
  Types: `String :: io_lib:latin1_string(), Result :: io_lib:latin1_string(); (Char) -> CharResult when Char :: char(), CharResult :: char()`.
  """.
  -spec to_lower(String) -> Result.

  -doc """
  The specified string or character is case-converted. Notice that the supported character set is ISO/IEC 8859-1 (also called Latin 1); all values outside this set are unchanged.
  Types: `String :: io_lib:latin1_string(), Result :: io_lib:latin1_string(); (Char) -> CharResult when Char :: char(), CharResult :: char()`.
  """.
  -spec to_upper(String) -> Result.

  -doc """
  Returns a list of tokens in String, separated by the characters in SeparatorList.
  Types: `String :: string(), SeparatorList :: string(), Tokens :: [Token :: nonempty_string()]`.
  """.
  -spec tokens(String, SeparatorList) -> Tokens.

  -doc """
  Equivalent to trim(String, both).
  Types: `String :: unicode:chardata()`.
  """.
  -spec trim(String) -> unicode:chardata().

  -doc """
  Equivalent to trim(String, Dir, Whitespace}) where Whitespace is the set of nonbreakable whitespace codepoints, defined as Pattern_White_Space in Unicode Standard Annex #31.
  Types: `String :: unicode:chardata(), Dir :: direction() | both`.
  """.
  -spec trim(String, Dir) -> unicode:chardata().

  -doc """
  Returns a string, where leading or trailing, or both, Characters have been removed.
  Types: `String :: unicode:chardata(), Dir :: direction() | both, Characters :: [grapheme_cluster()]`.
  """.
  -spec trim(String, Dir, Characters) -> unicode:chardata().

  -doc """
  Converts String to uppercase.
  """.
  -spec uppercase(String :: unicode:chardata()) -> unicode:chardata().

  -doc """
  Equivalent to words(String, $ ).
  Types: `String :: string(), Count :: pos_integer()`.
  """.
  -spec words(String) -> Count.

  -doc """
  Returns the number of words in String, separated by blanks or Character.
  Types: `String :: string(), Character :: char(), Count :: pos_integer()`.
  """.
  -spec words(String, Character) -> Count.
