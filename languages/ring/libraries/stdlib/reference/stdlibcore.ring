load "stdlibcore.ring"

# check whether the application has been compiled using Ring2EXE
# Returns the result of the test (0,1)
func IsAppCompiled

# get effective arguments passed to the Ring script
# Returns list of strings. Empty list if no arguments passed to the Ring script
func AppArguments

# get the path of the application folder
func AppPath

# get the path of the file only - remove file name
func JustFilePath  cFile

# get the Name of the file only - remove file path
func JustFileName  cFile

# create a copy from a list or object
# Returns the new copy of the list or the object
func Value  vlistorobj

# execute a Function ncount times
func Times  ncount,f

# execute a Function on each list item
# Returns new list after applying the Function to each item
func Map  alist,cFunc

# execute a Function on each list item to filter items
# Returns new list after filtering the items using the Function
func Filter  alist,cFunc

# apply function cFunc to each result xResult from a list aList, return an accumulated value xResult
# Returns final value after applying the function iteratively to each result
func Reduce  aList,cFunc,xInitial

# convert string words to list items
# Returns new list
func Split (cString, delimiter)

# convert string words to list items
# Returns new list
func SplitMany  cString,cCharacters

# return a copy with the first letter capitalized
# Returns capitalized string
func Capitalized  str

# check whether a character is special or not
# Returns the result of the test (0,1)
func IsSpecial  char

# check whether a character is vowel or not
# Returns the result of the test (0,1)
func IsVowel  char

# return the lines count in a text file.
# Returns the number of lines (lines count).
func LineCount  text

# return the factorial of a number.
# Returns factorial of a number.
func Factorial  n  if n = 0 return 1 ok nRes = 1 for t=1 to n nRes *= t next return nRes

# return the fibonacci number.
# Returns fibonacci number.
func Fibonacci  n

# check whether a number is prime or not
# Returns the result of the test (0,1)
func IsPrime  num

# returns an integer value indicating the sign of a number.
# Returns the result of the test (-1,0,1).
func Sign  n

# Write list items to text file (each item in new line).
# Returns No Output
func List2File  aList,cFileName

# Read text file and convert lines to list items
# Returns The new list.
func File2List  cFileName

# Returns true if the given string ends with the specified substring. Trailing white spaces are ignored.
# Returns Returns the result of search (0,1)
func Endswith  str, substr

# Returns true if the given string starts with the specified substring. Leading white spaces are ignored.
# Returns Returns the result of search (0,1)
func Startswith  str, substr

# Finding of the greatest common divisor of two integers.
# Returns The greatest common divisor.
func Gcd  gcd, b

# Compute the least common multiple of two integers.
# Returns The least common multiple.
func Lcm  m,n

# Compute the sum of a list of integers.
# Returns Sum of a list.
func Sumlist  bList

# Compute the product of a list of integers.
# Returns Product of a list.
func Prodlist  bList

# Test whether an integer is even or odd.
# Returns Result of test (1=odd 2=even).
func Evenorodd  n

# Compute the factors of a positive integer.
# Returns Result of compute.
func Factors  n

# Check if a sequence of characters is a palindrome or not.
# Returns Result of check.
func Palindrome  aString

# Check whether a given year is a leap year in the Gregorian calendar.
# Returns Result of check.
func Isleapyear  year

# Compute the sequence of binary digits for a given non-negative integer.
# Returns Result of compute.
func Binarydigits  a

# Multiply two matrices together.
# Returns Result of multiply.
func Matrixmulti  A, B

# Transpose an arbitrarily sized rectangular Matrix.
# Returns Result of transpose.
func Matrixtrans  matrix

# Return the day of the week of given date. (yyyy-mm-dd)
# Returns The day of the week.
func Dayofweek  date

# Fridays the 13th between start and end year.
# Returns Dates of Fridays on 13th.
func Fridays  year1, year2

# Generates all permutations of n different numerals.
# Returns Permutations of numerals.
func Permutation  a

# Sleep for the given amount of time.
# Returns Result of sleeping.
func Sleep  x

# Read a file line by line.
# Returns Result of reading.
func Readline  fp

# Check if the current file is the main source file
# Returns True/False
func IsMainSourceFile

# Return a position of a substring starting from a given position in a string.
# Returns Position of substring.
func Substring  str,substr,n

# Change substring from given position for given position with a substring.
# Returns Result string.
func Changestring  text, pos1, pos2, str

# Make Directory
func MakeDir  cFolder

# Execute system command without displaying the output
# Returns None
func SystemSilent  cCmd

# Convert a string to a Base32 encoded string
# Returns Base32 encoded string
func StringToBase32  cInputString

# Convert a Base32 encoded string back to original string
# Returns Decoded string
func Base32ToString  cInputString

# Convert a string to a Base64 encoded string
# Returns Base64 encoded string
func StringToBase64  cInputString

# Convert a Base64 encoded string back to original string
# Returns Decoded string
func Base64ToString  cInputString

# Test whether the supplied string reads the same forwards and backwards.
func IsPalindrome aString

# Reverse the indicated range of a list in place using one-based indices.
func permutationReverse a, first, last

# Determine the byte length of an open file by seeking to its end.
func Fsize fh

# Convert a date and time to seconds from the Unix epoch. Supply day/month/year and hours:minutes:seconds.
func EpochTime Date, Time

# Remove leading spaces and tabs while keeping trailing whitespace.
func TrimLeft cStr

# Remove trailing spaces and tabs while keeping leading whitespace.
func TrimRight cStr

# Remove spaces and tabs throughout the string, including between words.
func TrimAll cStr

# Remove newline characters from a string before processing a line of input.
func chomp cStr

# Run a trusted command and collect its output. The helper requires writable temporary storage.
func SystemCmd cmd

# Collect paths matching the given extension under a directory. For example, `ListAllFiles(".", "*.ring")`.
func ListAllFiles cPath,cExt

# Filter a directory listing by extension and collect matching file paths recursively.
func ListAllFiles_Process cPath,aList,cExt

# Create a directory and change into it. Relative paths then resolve from the new directory.
func OSCreateOpenFolder cFolder

# Copy a folder from a parent directory using platform file commands.
func OSCopyFolder cParentFolder,cFolder

# Remove a folder with the platform command. Verify the path and contents first.
func OSDeleteFolder cFolder

# Copy a file into the working directory using the platform copy command.
func OSCopyFile cFile

# Remove the specified file using the platform command. Verify the path before calling.
func OSDeleteFile cFile

# Rename the source path to the supplied destination using the platform command.
func OSRenameFile cOldFile,cNewFile

# Format a list as Ring source text. The result is a string.
func List2Code aList

# Return the character codes of the input string in order.
func Str2ASCIIList cStr

# Convert a list of character codes to text. Use `Str2ASCIIList` for the reverse operation.
func ASCIIList2Str aList

# Read the named component from the current time list.
func timeInfo  item

# Check the inclusive interval. Both the lower and upper bound count as matches.
func IsBetween x, min, max

# Return true when every item in the child list can be found in the parent list.
func IsListContainsItems aParent,aChild

# Return a shuffled copy of a nonempty list. An empty list or a non-list value raises an error.
func RandomList aInput

# Choose one item from a nonempty list. An empty list raises an error.
func RandomItem aList

# Compare values, descending into nested lists to check corresponding items.
func CheckEquality aItem1, aItem2

# Keep a numeric input or parse a string. Return zero if conversion fails.
func NumOrZero cNum
