#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSAffineTransform`. Include `<Foundation/Foundation.h>`.
@interface NSAffineTransform : NSObject

  /// Return an autoreleased instance of this class.
  + (NSAffineTransform*)transform;

  /// Appends the transform matrix to the receiver. This is done by performing a matrix multiplication of the receiver with aTransform so that aTransform is the first transform applied to the user coordinate. The new matrix then replaces the receiver's matrix.
  - (void)appendTransform: (NSAffineTransform*)aTransform;

  /// Initialize the receiever's instance with the instance represented by aTransform.
  - (id)initWithTransform: (NSAffineTransform*)aTransform;

  /// Calculates the inverse of the receiver's matrix and replaces the receiever's matrix with it.
  - (void)invert;

  /// Prepends the transform matrix to the receiver. This is done by performing a matrix multiplication of the receiver with aTransform so that aTransform is the last transform applied to the user coordinate. The new matrix then replaces the receiver's matrix.
  - (void)prependTransform: (NSAffineTransform*)aTransform;

  /// Applies the rotation specified by angle in degrees. Points transformed with the transformation matrix of the receiver are rotated counter-clockwise by the number of degrees specified by angle.
  - (void)rotateByDegrees: (CGFloat)angle;

  /// Applies the rotation specified by angle in radians. Points transformed with the transformation matrix of the receiver are rotated counter-clockwise by the number of radians specified by angle.
  - (void)rotateByRadians: (CGFloat)angleRad;

  /// Scales the transformation matrix of the reciever by the factor specified by scale.
  - (void)scaleBy: (CGFloat)scale;

  /// Scales the X axis of the receiver's transformation matrix by scaleX and the Y axis of the transformation matrix by scaleY.
  - (void)scaleXBy: (CGFloat)scaleX yBy: (CGFloat)scaleY;

  /// Sets the structure which represents the matrix of the reciever. The struct is of the form: {m11, m12, m21, m22, tX, tY}
  - (void)setTransformStruct: (NSAffineTransformStruct)val;

  /// Transforms a single point based on the transformation matrix. Returns the resulting point.
  - (NSPoint)transformPoint: (NSPoint)aPoint;

  /// Transforms the NSSize represented by aSize using the reciever's transformation matrix. Returns the resulting NSSize. NB. A transform can result in negative size components ... so calling code should check for and deal with that situation.
  - (NSSize)transformSize: (NSSize)aSize;

  /// Returns the NSAffineTransformStruct structure which represents the matrix of the reciever. The struct is of the form: {m11, m12, m21, m22, tX, tY}
  - (NSAffineTransformStruct)transformStruct;

  /// Applies the translation specified by tranX and tranY to the receiver's matrix. Points transformed by the reciever's matrix after this operation will be shifted in position based on the specified translation.
  - (void)translateXBy: (CGFloat)tranX yBy: (CGFloat)tranY;

@end
