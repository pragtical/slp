uses Types;

/// Return the center point of a rectangle.
function CenterPoint(): TPointF;

/// Check if two rectangles are equal.
function EqualRect(const r1,r2 : TRect): Boolean;

/// Check if two rectangles are equal.
function EqualRect(const r1,r2 : TRectF): Boolean;

/// Create a rectangle record.
function Rect(Left,Top,Right,Bottom : Integer): TRect;

/// Create a rectangle, given a position and size.
function Bounds(ALeft,ATop,AWidth,AHeight : Integer): TRect;

/// Create a point.
function Point(x,y : Integer): TPoint;

/// Check whether a point is inside a rectangle. PtInRect returns True if p is located inside Rect, and False if it is located outside the rectangle.
function PtInRect(const Rect : TRect; const p : TPoint): Boolean;

/// Check whether a point is inside a rectangle. PtInRect returns True if p is located inside Rect, and False if it is located outside the rectangle.
function PtInRect(const Rect : TRectF; const p : TPointF): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(const Rect1, Rect2: TRect): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(const Rect1, Rect2: TRectF): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(var Rect : TRect; const R1,R2 : TRect): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(var Rect : TRectF; const R1,R2 : TRectF): Boolean;

/// Return the union of 2 rectangles.
function UnionRect(var Rect : TRect; const R1,R2 : TRect): Boolean;

/// Return the union of 2 rectangles.
function UnionRect(var Rect : TRectF; const R1,R2 : TRectF): Boolean;

/// Return the union of 2 rectangles.
function UnionRect(const R1,R2 : TRect): TRect;

/// Return the union of 2 rectangles.
function UnionRect(const R1,R2 : TRectF): TRectF;

/// Check whether a rectangle is empty.
function IsRectEmpty(const Rect : TRectF): Boolean;

/// Check whether a rectangle is empty.
function IsRectEmpty(const Rect : TRect): Boolean;

/// Offset the rectangle.
function OffsetRect(var Rect : TRect;DX : Integer;DY : Integer): Boolean;

/// Offset the rectangle.
function OffsetRect(var Rect : TRectF;DX : Single;DY : Single): Boolean;

/// Return the center point of a rectangle.
function CenterPoint(const Rect: TRect): TPoint;

/// Increase the rectangle in size, keeping it centered.
function InflateRect(var Rect: TRect; dx: Integer; dy: Integer): Boolean;

/// Increase the rectangle in size, keeping it centered.
function InflateRect(var Rect: TRectF; dx: single; dy: Single): Boolean;

/// Return the size of the rectangle.
function Size(AWidth, AHeight: Integer): TSize;

/// Return the size of the rectangle.
function Size(const ARect: TRect): TSize;

/// Check whether a point is inside a rectangle. PtInRect returns True if p is located inside Rect, and False if it is located outside the rectangle.
function PtInRect(const Rect : TRect;const p : TPoint): Boolean;

/// Check whether a point is inside a rectangle. PtInRect returns True if p is located inside Rect, and False if it is located outside the rectangle.
function PtInRect(const Rect : TRectF;const p : TPointF): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(var Rect : TRect;const R1,R2 : TRect): Boolean;

/// Return the intersection of 2 rectangles.
function IntersectRect(var Rect : TRectF;const R1,R2 : TRectF): Boolean;

/// Return the union of 2 rectangles.
function UnionRect(var Rect : TRect;const R1,R2 : TRect): Boolean;

/// Return the union of 2 rectangles.
function UnionRect(var Rect : TRectF;const R1,R2 : TRectF): Boolean;

/// Offset the rectangle.
function OffsetRect(var Rect: TRectF; DX: Single; DY: Single): Boolean;
