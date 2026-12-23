import 'dart:html';

/// An opaque canvas object representing a gradient.
///
/// Created by calling the methods CanvasRenderingContext2D.createLinearGradient or CanvasRenderingContext2D.createRadialGradient on a CanvasRenderingContext2D object.
class CanvasGradient {

  /// Adds a color stop to this gradient at the offset.
  ///
  /// The `offset` can range between 0.0 and 1.0.
  void addColorStop(num offset, String color);

}
