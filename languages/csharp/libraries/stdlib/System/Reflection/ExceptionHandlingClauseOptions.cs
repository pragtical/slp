using System.Reflection;

/// <summary>Identifies kinds of exception-handling clauses.</summary>
public enum ExceptionHandlingClauseOptions {

  /// <summary>The clause accepts all exceptions that derive from a specified type.</summary>
  Clause,

  /// <summary>The clause contains user-specified instructions that determine whether the exception should be ignored (that is, whether normal execution should resume), be handled by the associated handler, or be passed on to the next clause.</summary>
  Filter,

  /// <summary>The clause is executed whenever the try block exits, whether through normal control flow or because of an unhandled exception.</summary>
  Finally,

  /// <summary>The clause is executed if an exception occurs, but not on completion of normal control flow.</summary>
  Fault,
}
