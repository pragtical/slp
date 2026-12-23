using Microsoft.VisualBasic;

/// <summary>The `FileSystem` module contains the procedures that are used to perform file, directory or folder, and system operations. The `My` feature gives you better productivity and performance in file I/O operations than using the `FileSystem` module. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
public class FileSystem {

  /// <summary>Changes the current directory or folder. The `My` feature gives you better productivity and performance in file I/O operations than the `ChDir` function. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.CurrentDirectory` .</summary>
  /// <param name="Path">Required. A string expression that identifies which directory or folder becomes the new default directory or folder. `Path` may include the drive. If no drive is specified, `ChDir` changes the default directory or folder on the current drive.</param>
  /// <exception cref="T:System.ArgumentException">`Path` is empty.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Invalid drive is specified, or drive is unavailable.</exception>
  public static void ChDir(string Path);

  /// <summary>Changes the current drive.</summary>
  /// <param name="Drive">Required. String expression that specifies an existing drive. If you supply a zero-length string (""), the current drive does not change. If the `Drive` argument is a multiple-character string, `ChDrive` uses only the first letter.</param>
  /// <exception cref="T:System.IO.IOException">Invalid drive is specified, or drive is unavailable.</exception>
  public static void ChDrive(char Drive);

  /// <summary>Changes the current drive.</summary>
  /// <param name="Drive">Required. String expression that specifies an existing drive. If you supply a zero-length string (""), the current drive does not change. If the `Drive` argument is a multiple-character string, `ChDrive` uses only the first letter.</param>
  /// <exception cref="T:System.IO.IOException">Invalid drive is specified, or drive is unavailable.</exception>
  public static void ChDrive(string Drive);

  /// <summary>Returns a string representing the current path. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than `CurDir`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.CurrentDirectory`.</summary>
  /// <returns>A string representing the current path.</returns>
  public static string CurDir();

  /// <summary>Returns a string representing the current path. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than `CurDir`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.CurrentDirectory`.</summary>
  /// <param name="Drive">Optional. `Char` expression that specifies an existing drive. If no drive is specified, or if `Drive` is a zero-length string (""), `CurDir` returns the path for the current drive.</param>
  /// <returns>A string representing the current path.</returns>
  public static string CurDir(char Drive);

  /// <summary>Returns a string representing the name of a file, directory, or folder that matches a specified pattern or file attribute, or the volume label of a drive. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than the `Dir` function. See `Microsoft.VisualBasic.FileIO.FileSystem.GetDirectoryInfo(System.String)` for more information.</summary>
  /// <returns>A string representing the name of a file, directory, or folder that matches a specified pattern or file attribute, or the volume label of a drive.</returns>
  public static string Dir();

  /// <summary>Returns a string representing the name of a file, directory, or folder that matches a specified pattern or file attribute, or the volume label of a drive. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than the `Dir` function. See `Microsoft.VisualBasic.FileIO.FileSystem.GetDirectoryInfo(System.String)` for more information.</summary>
  /// <param name="PathName">Optional. A string expression that specifies a file name, directory or folder name, or drive volume label. A zero-length string (`""`) is returned if `PathName` is not found.</param>
  /// <param name="Attributes">Optional. Enumeration or numeric expression whose value specifies file attributes. If omitted, `Dir` returns files that match `Pathname` but have no attributes.</param>
  /// <returns>A string representing the name of a file, directory, or folder that matches a specified pattern or file attribute, or the volume label of a drive.</returns>
  public static string Dir(string PathName, FileAttribute Attributes = 0);

  /// <summary>Returns a Boolean value `True` when the end of a file opened for `Random` or sequential `Input` has been reached.</summary>
  /// <param name="FileNumber">Required. An `Integer` that contains any valid file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  /// <returns>A Boolean value `True` when the end of a file opened for `Random` or sequential `Input` has been reached.</returns>
  public static bool EOF(int FileNumber);

  /// <summary>Returns an enumeration representing the file mode for files opened using the `FileOpen` function. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than the `FileAttr` function. See `Microsoft.VisualBasic.FileIO.FileSystem.GetFileInfo(System.String)` for more information.</summary>
  /// <param name="FileNumber">Required. `Integer`. Any valid file number.</param>
  /// <returns>One of the following values: ```Value``File access mode````1```OpenMode.Input`````2```OpenMode.Output`````4```OpenMode.Random`````8```OpenMode.Append`````32```OpenMode.Binary````</returns>
  public static OpenMode FileAttr(int FileNumber);

  /// <summary>Concludes input/output (I/O) to a file opened using the `FileOpen` function. `My` gives you better productivity and performance in file I/O operations. See `Microsoft.VisualBasic.FileIO.FileSystem` for more information.</summary>
  /// <param name="FileNumbers">Optional. Parameter array of 0 or more channels to be closed.</param>
  /// <exception cref="T:System.IO.IOException">`FileNumber` does not exist.</exception>
  public static void FileClose(params int[] FileNumbers);

  /// <summary>Copies a file. The `Microsoft.VisualBasic.FileIO.FileSystem` gives you better productivity and performance in file I/O operations than `FileCopy`. See `Microsoft.VisualBasic.FileIO.FileSystem.CopyFile(System.String,System.String)` for more information.</summary>
  /// <param name="Source">Required. A string expression that specifies the name of the file to be copied. `Source` may include the directory or folder, and drive, of the source file.</param>
  /// <param name="Destination">Required. A string expression that specifies the destination file name. `Destination` may include the directory or folder, and drive, of the destination file.</param>
  /// <exception cref="T:System.ArgumentException">`Source` or `Destination` is invalid or not specified.</exception>
  /// <exception cref="T:System.IO.IOException">File is already open.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">File does not exist.</exception>
  public static void FileCopy(string Source, string Destination);

  /// <summary>Returns a `Date` value that indicates the date and time a file was written to. The `My` feature gives you better productivity and performance in file I/O operations than `FileDateTime`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.GetFileInfo(System.String)`.</summary>
  /// <param name="PathName">Required. A string expression that specifies a file name. `PathName` may include the directory or folder, and the drive.</param>
  /// <exception cref="T:System.ArgumentException">`PathName` is invalid or contains wildcards.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Target file does not exist.</exception>
  /// <returns>`Date` value that indicates the date and time a file was created or last modified.</returns>
  public static DateTime FileDateTime(string PathName);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <param name="ArrayIsDynamic">Optional. Applies only when writing an array. Specifies whether the array is to be treated as dynamic and whether an array descriptor describing the size and bounds of the array is necessary.</param>
  /// <param name="StringIsFixedLength">Optional. Applies only when writing a string. Specifies whether to write a two-byte descriptor for the string that describes the length. The default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref Array Value, long RecordNumber = -1, bool ArrayIsDynamic = false, bool StringIsFixedLength = false);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref bool Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref byte Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref char Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref DateTime Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref decimal Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref double Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref short Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref int Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref long Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref float Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <param name="StringIsFixedLength">Optional. Applies only when writing a string. Specifies whether to write a two-byte descriptor for the string that describes the length. The default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref string Value, long RecordNumber = -1, bool StringIsFixedLength = false);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGet`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileGet(int FileNumber, ref ValueType Value, long RecordNumber = -1);

  /// <summary>Reads data from an open disk file into a variable. The `My` feature gives you better productivity and performance in file I/O operations than `FileGetObject`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name into which data is read.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which reading starts.</param>
  public static void FileGetObject(int FileNumber, ref object Value, long RecordNumber = -1);

  /// <summary>Returns a value that specifies the length of a file in bytes. The `My` feature gives you better productivity and performance in file I/O operations than `FileLen`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.GetFileInfo(System.String)`.</summary>
  /// <param name="PathName">Required. A string expression that specifies a file. `PathName` may include the directory or folder, and the drive.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">File does not exist.</exception>
  /// <returns>The length of a file in bytes.</returns>
  public static long FileLen(string PathName);

  /// <summary>Opens a file for input or output. The `My` feature gives you better productivity and performance in file I/O operations than `FileOpen`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number. Use the `FreeFile` function to obtain the next available file number.</param>
  /// <param name="FileName">Required. A string expression that specifies a file name - may include directory or folder, and drive.</param>
  /// <param name="Mode">Required. Enumeration specifying the file mode: `Append`, `Binary`, `Input`, `Output`, or `Random`. For more information, see `Microsoft.VisualBasic.OpenMode` .</param>
  /// <param name="Access">Optional. Enumeration specifying the operations permitted on the open file: `Read`, `Write`, or `ReadWrite`. Defaults to `ReadWrite`. For more information, see `Microsoft.VisualBasic.OpenAccess` .</param>
  /// <param name="Share">Optional. Enumeration specifying the operations not permitted on the open file by other processes: `Shared`, `Lock Read`, `Lock Write`, and `Lock Read Write`. Defaults to `Lock Read Write`. For more information, see `Microsoft.VisualBasic.OpenShare` .</param>
  /// <param name="RecordLength">Optional. Number less than or equal to 32,767 (bytes). For files opened for random access, this value is the record length. For sequential files, this value is the number of characters buffered.</param>
  /// <exception cref="T:System.ArgumentException">Record length is negative (and not equal to -1).</exception>
  /// <exception cref="T:System.IO.IOException">`FileName` is already open, or `FileName` is invalid.</exception>
  public static void FileOpen(int FileNumber, string FileName, OpenMode Mode, OpenAccess Access = -1, OpenShare Share = -1, int RecordLength = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <param name="ArrayIsDynamic">Optional. Applies only when writing an array. Specifies whether the array is to be treated as dynamic, and whether to write an array descriptor for the string that describes the length.</param>
  /// <param name="StringIsFixedLength">Optional. Applies only when writing a string. Specifies whether to write a two-byte string length descriptor for the string to the file. The default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, Array Value, long RecordNumber = -1, bool ArrayIsDynamic = false, bool StringIsFixedLength = false);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, bool Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, byte Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, char Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, DateTime Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, decimal Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, double Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, short Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, int Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, long Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, float Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <param name="StringIsFixedLength">Optional. Applies only when writing a string. Specifies whether to write a two-byte string length descriptor for the string to the file. The default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, string Value, long RecordNumber = -1, bool StringIsFixedLength = false);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(int FileNumber, ValueType Value, long RecordNumber = -1);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePut`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  /// <exception cref="T:System.ArgumentException">`RecordNumber` &lt; 1 and not equal to -1.</exception>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FilePut(object FileNumber, object Value, object RecordNumber);

  /// <summary>Writes data from a variable to a disk file. The `My` feature gives you better productivity and performance in file I/O operations than `FilePutObject`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Valid variable name that contains data written to disk.</param>
  /// <param name="RecordNumber">Optional. Record number (`Random` mode files) or byte number (`Binary` mode files) at which writing starts.</param>
  public static void FilePutObject(int FileNumber, object Value, long RecordNumber = -1);

  /// <summary>Assigns an output line width to a file opened by using the `FileOpen` function.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="RecordWidth">Required. Numeric expression in the range 0-255, inclusive, which indicates how many characters appear on a line before a new line is started. If `RecordWidth` equals 0, there is no limit to the length of a line. The default value for `RecordWidth` is 0.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void FileWidth(int FileNumber, int RecordWidth);

  /// <summary>Returns an `Integer` value that represents the next file number available for use by the `FileOpen` function.</summary>
  /// <exception cref="T:System.IO.IOException">More than 255 files are in use.</exception>
  /// <returns>An integer value that represents the next file number available for use by the `FileOpen` function.</returns>
  public static int FreeFile();

  /// <summary>Returns a `FileAttribute` value that represents the attributes of a file, directory, or folder. The `My` feature gives you better productivity and performance in file I/O operations than `FileAttribute`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="PathName">Required. A string expression that specifies a file, directory, or folder name. `PathName` can include the directory or folder, and the drive.</param>
  /// <exception cref="T:System.IO.IOException">`Pathname` is invalid or contains wildcards.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Target file does not exist.</exception>
  /// <returns>A bitwise combination of the enumeration values.</returns>
  public static FileAttribute GetAttr(string PathName);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref bool Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref byte Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref char Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref DateTime Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref decimal Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref double Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref short Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref int Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref long Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref object Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref float Value);

  /// <summary>Reads data from an open sequential file and assigns the data to variables.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Value">Required. Variable that is assigned the values read from the file - cannot be an array or object variable.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Input(int FileNumber, ref string Value);

  /// <summary>Returns `String` value that contains characters from a file opened in `Input` or `Binary` mode. The `My` feature gives you better productivity and performance in file I/O operations than `InputString`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="CharCount">Required. Any valid numeric expression specifying the number of characters to read.</param>
  /// <exception cref="T:System.IO.IOException">`FileNumber` does not exist.</exception>
  /// <exception cref="T:System.ArgumentException">`CharCount` &lt; 0 or &gt; 214.</exception>
  /// <returns>A string that contains characters from a file opened in `Input` or `Binary` mode. The `My` feature gives you better productivity and performance in file I/O operations than `InputString`.</returns>
  public static string InputString(int FileNumber, int CharCount);

  /// <summary>Deletes files from a disk. The `My` feature gives you better productivity and performance in file I/O operations than `Kill`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem` .</summary>
  /// <param name="PathName">Required. A string expression that specifies one or more file names to be deleted. `PathName` can include the directory or folder, and the drive.</param>
  /// <exception cref="T:System.IO.IOException">Target file(s) open.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Target file(s) not found.</exception>
  /// <exception cref="T:System.Security.SecurityException">Permission denied.</exception>
  public static void Kill(string PathName);

  /// <summary>Reads a single line from an open sequential file and assigns it to a `String` variable.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <exception cref="T:System.IO.EndOfStreamException">End of file reached.</exception>
  /// <exception cref="T:System.IO.IOException">`FileNumber` does not exist.</exception>
  /// <returns>Reads a single line from an open sequential file and assigns it to a `String` variable.</returns>
  public static string LineInput(int FileNumber);

  /// <summary>Returns a value that specifies the current read/write position in an open file.</summary>
  /// <param name="FileNumber">Required. Any valid `Integer` file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  /// <returns>The current read/write position in an open file.</returns>
  public static long Loc(int FileNumber);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Lock(int FileNumber);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Record">Optional. Number of the only record or byte to lock or unlock.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Lock(int FileNumber, long Record);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="FromRecord">Optional. Number of the first record or byte to lock or unlock.</param>
  /// <param name="ToRecord">Optional. Number of the last record or byte to lock or unlock.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Lock(int FileNumber, long FromRecord, long ToRecord);

  /// <summary>Returns the size, in bytes, of a file opened by using the `FileOpen` function. The `My` feature gives you better productivity and performance in file I/O operations than `LOF`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. An integer that contains a valid file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  /// <returns>The size, in bytes, of a file opened by using the `FileOpen` function. The `My` feature gives you better productivity and performance in file I/O operations than `LOF`.</returns>
  public static long LOF(int FileNumber);

  /// <summary>Creates a new directory. The `My` feature gives you better productivity and performance in file I/O operations than `MkDir`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem.CreateDirectory(System.String)`.</summary>
  /// <param name="Path">Required. A string expression that identifies the directory to be created. The `Path` may include the drive. If no drive is specified, `MkDir` creates the new directory on the current drive.</param>
  /// <exception cref="T:System.ArgumentException">`Path` is not specified or is empty.</exception>
  /// <exception cref="T:System.Security.SecurityException">Permission denied.</exception>
  /// <exception cref="T:System.IO.IOException">Directory already exists.</exception>
  public static void MkDir(string Path);

  /// <summary>Writes display-formatted data to a sequential file.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Output">Optional. Zero or more comma-delimited expressions to write to a file. The `Output` argument settings are: `T:System.IO.IOException`: File mode is invalid. `T:System.IO.IOException`: `FileNumber` does not exist.</param>
  public static void Print(int FileNumber, params object[] Output);

  /// <summary>Writes display-formatted data to a sequential file.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Output">Optional. Zero or more comma-delimited expressions to write to a file. The `Output` argument settings are: `T:System.IO.IOException`: File mode is invalid. `T:System.IO.IOException`: `FileNumber` does not exist.</param>
  public static void PrintLine(int FileNumber, params object[] Output);

  /// <summary>Renames a disk file or directory. The `My` feature gives you better productivity and performance in file I/O operations than `Rename`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="OldPath">Required. A string expression that specifies the existing file name and location. `OldPath` may include the directory, and drive, of the file.</param>
  /// <param name="NewPath">Required. A string expression that specifies the new file name and location. `NewPath` may include directory and drive of the destination location. The file name specified by `NewPath` cannot already exist.</param>
  /// <exception cref="T:System.ArgumentException">Path is invalid.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`OldPath` file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">Cannot rename to different device.</exception>
  public static void Rename(string OldPath, string NewPath);

  /// <summary>Closes all disk files opened by using the `FileOpen` function. The `My` feature gives you better productivity and performance in file I/O operations than `Reset`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  public static void Reset();

  /// <summary>Removes an existing directory. The `My` feature gives you better productivity and performance in file I/O operations than `RmDir`. For more information, see `erload:Microsoft.VisualBasic.FileIO.FileSystem.DeleteDirectory`.</summary>
  /// <param name="Path">Required. A string expression that identifies the directory or folder to be removed. `Path` can include the drive. If no drive is specified, `RmDir` removes the directory on the current drive.</param>
  /// <exception cref="T:System.ArgumentException">`Path` is not specified or is empty.</exception>
  /// <exception cref="T:System.IO.IOException">Target directory contains files.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Directory does not exist.</exception>
  public static void RmDir(string Path);

  /// <summary>Returns a `Long` specifying the current read/write position in a file opened by using the `FileOpen` function, or sets the position for the next read/write operation in a file opened by using the `FileOpen` function. The `My` feature gives you better productivity and performance in file I/O operations than `Seek`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. An `Integer` that contains a valid file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  /// <returns>A `Long` specifying the current read/write position in a file opened by using the `FileOpen` function, or sets the position for the next read/write operation in a file opened by using the `FileOpen` function.</returns>
  public static long Seek(int FileNumber);

  /// <summary>Returns a `Long` specifying the current read/write position in a file opened by using the `FileOpen` function, or sets the position for the next read/write operation in a file opened by using the `FileOpen` function. The `My` feature gives you better productivity and performance in file I/O operations than `Seek`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. An `Integer` that contains a valid file number.</param>
  /// <param name="Position">Required. Number in the range 1-2,147,483,647, inclusive, that indicates where the next read/write operation should occur.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Seek(int FileNumber, long Position);

  /// <summary>Sets attribute information for a file. The `My` feature gives you better productivity and performance in file I/O operations than `SetAttr`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="PathName">Required. A string expression that specifies a file name. `PathName` can include directory or folder, and drive.</param>
  /// <param name="Attributes">Required. Constant or numeric expression, whose sum specifies file attributes.</param>
  /// <exception cref="T:System.ArgumentException">`Attribute` type is invalid.</exception>
  public static void SetAttr(string PathName, FileAttribute Attributes);

  /// <summary>Used with the `Print` or `PrintLine` function to position output.</summary>
  /// <param name="Count">Required. The number of spaces to insert before displaying or printing the next expression in a list.</param>
  /// <returns>Used with the `Print` or `PrintLine` function to position output.</returns>
  public static SpcInfo SPC(short Count);

  /// <summary>Used with the `Print` or `PrintLine` functions to position output.</summary>
  /// <returns>Used with the `Print` or `PrintLine` functions to position output.</returns>
  public static TabInfo TAB();

  /// <summary>Used with the `Print` or `PrintLine` functions to position output.</summary>
  /// <param name="Column">Optional. The column number moved to before displaying or printing the next expression in a list. If omitted, `TAB` moves the insertion point to the start of the next print zone.</param>
  /// <returns>Used with the `Print` or `PrintLine` functions to position output.</returns>
  public static TabInfo TAB(short Column);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Unlock(int FileNumber);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="Record">Optional. Number of the only record or byte to lock or unlock.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Unlock(int FileNumber, long Record);

  /// <summary>Controls access by other processes to all or part of a file opened by using the `Open` function. The `My` feature gives you better productivity and performance in file I/O operations than `Lock` and `Unlock`. For more information, see `Microsoft.VisualBasic.FileIO.FileSystem`.</summary>
  /// <param name="FileNumber">Required. Any valid file number.</param>
  /// <param name="FromRecord">Optional. Number of the first record or byte to lock or unlock.</param>
  /// <param name="ToRecord">Optional. Number of the last record or byte to lock or unlock.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Unlock(int FileNumber, long FromRecord, long ToRecord);

  /// <summary>Writes data to a sequential file. Data written with `Write` is usually read from a file by using `Input`.</summary>
  /// <param name="FileNumber">Required. An `Integer` expression that contains any valid file number.</param>
  /// <param name="Output">Optional. One or more comma-delimited expressions to write to a file.</param>
  /// <exception cref="T:System.IO.IOException">File mode is invalid.</exception>
  public static void Write(int FileNumber, params object[] Output);

  /// <summary>Writes data to a sequential file. Data written with `Write` is usually read from a file by using `Input`.</summary>
  /// <param name="FileNumber">Required. An `Integer` expression that contains any valid file number.</param>
  /// <param name="Output">Optional. One or more comma-delimited expressions to write to a file.</param>
  public static void WriteLine(int FileNumber, params object[] Output);
}
