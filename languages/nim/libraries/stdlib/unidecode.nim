import std/unidecode

## This module is based on Python's [Unidecode](https://pypi.org/project/Unidecode/) module by Tomaz Solc, which in turn is based on the [Text::Unidecode](https://metacpan.org/pod/Text::Unidecode) Perl module by Sean M. Burke.
module unidecode

  ## Loads the datafile that `unidecode <#unidecode,string>`_ needs to work. This is only required if the module was compiled with the `--define:noUnidecodeTable` switch. This needs to be called by the main thread before any thread can make a call to `unidecode`.
  proc loadUnidecodeTable*(datafile = "unidecode.dat")

  ## Finds the sequence of ASCII characters that is the closest approximation to the UTF-8 string `s`.
  proc unidecode*(s: string): string
