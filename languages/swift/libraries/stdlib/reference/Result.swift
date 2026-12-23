/// Operations declared on `Result` by the Swift standard library.
extension Result {

  /// Call `Result.map` for a value of type `NewSuccess) -> Result<NewSuccess, Failure>`.
  func map(_ transform: (Success) -> NewSuccess) -> Result<NewSuccess, Failure>

  /// Returns a new result, mapping any failure value using the given transformation.
  func mapError(_ transform: (Failure) -> NewFailure) -> Result<Success, NewFailure>

  /// Call `Result.flatMap` for a value of type `Result<NewSuccess, Failure>) -> Result<NewSuccess, Failure>`.
  func flatMap(_ transform: (Success) -> Result<NewSuccess, Failure>) -> Result<NewSuccess, Failure>

  /// Returns a new result, mapping any failure value using the given transformation and unwrapping the produced result.
  func flatMapError(_ transform: (Failure) -> Result<Success, NewFailure>) -> Result<Success, NewFailure>

  /// Returns the success value as a throwing expression.
  func get() -> Success

}
