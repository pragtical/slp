using System.Text.RegularExpressions;

/// <summary>The exception that is thrown when the execution time of a regular expression pattern-matching method exceeds its time-out interval.</summary>
public class RegexMatchTimeoutException : TimeoutException {

  /// <summary>Gets the input text that the regular expression engine was processing when the time-out occurred.</summary>
  public string Input { get; }

  /// <summary>Gets the time-out interval for a regular expression match.</summary>
  public TimeSpan MatchTimeout { get; }

  /// <summary>Gets the regular expression pattern that was used in the matching operation when the time-out occurred.</summary>
  public string Pattern { get; }

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexMatchTimeoutException` class with a system-supplied message.</summary>
  public RegexMatchTimeoutException();

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexMatchTimeoutException` class with the specified message string.</summary>
  /// <param name="message">A string that describes the exception.</param>
  public RegexMatchTimeoutException(string message);

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexMatchTimeoutException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A string that describes the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception.</param>
  public RegexMatchTimeoutException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexMatchTimeoutException` class with information about the regular expression pattern, the input text, and the time-out interval.</summary>
  /// <param name="regexInput">The input text processed by the regular expression engine when the time-out occurred.</param>
  /// <param name="regexPattern">The pattern used by the regular expression engine when the time-out occurred.</param>
  /// <param name="matchTimeout">The time-out interval.</param>
  public RegexMatchTimeoutException(string regexInput, string regexPattern, TimeSpan matchTimeout);
}
