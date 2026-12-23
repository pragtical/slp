-- Computes area. Available for box, path, circle. A path input must be closed, else NULL is returned. Also, if the path is self-intersecting, the result may be meaningless.
-- `area(box '(2,2),(0,0)') → 4`
CREATE FUNCTION area( geometric_type ) RETURNS double precision;

-- Computes center point. Available for box, circle.
-- `center(box '(1,2),(0,0)') → (0.5,1)`
CREATE FUNCTION center( geometric_type ) RETURNS point;

-- Extracts box's diagonal as a line segment (same as lseg(box)).
-- `diagonal(box '(1,2),(0,0)') → [(1,2),(0,0)]`
CREATE FUNCTION diagonal( box ) RETURNS lseg;

-- Computes diameter of circle.
-- `diameter(circle '<(0,0),2>') → 4`
CREATE FUNCTION diameter( circle ) RETURNS double precision;

-- Computes vertical size of box.
-- `height(box '(1,2),(0,0)') → 2`
CREATE FUNCTION height( box ) RETURNS double precision;

-- Is path closed?
-- `isclosed(path '((0,0),(1,1),(2,0))') → t`
CREATE FUNCTION isclosed( path ) RETURNS boolean;

-- Is path open?
-- `isopen(path '[(0,0),(1,1),(2,0)]') → t`
CREATE FUNCTION isopen( path ) RETURNS boolean;

-- Computes the total length. Available for lseg, path.
-- `length(path '((-1,0),(1,0))') → 4`
CREATE FUNCTION length( geometric_type ) RETURNS double precision;

-- Returns the number of points. Available for path, polygon.
-- `npoints(path '[(0,0),(1,1),(2,0)]') → 3`
CREATE FUNCTION npoints( geometric_type ) RETURNS integer;

-- Converts path to closed form.
-- `pclose(path '[(0,0),(1,1),(2,0)]') → ((0,0),(1,1),(2,0))`
CREATE FUNCTION pclose( path ) RETURNS path;

-- Converts path to open form.
-- `popen(path '((0,0),(1,1),(2,0))') → [(0,0),(1,1),(2,0)]`
CREATE FUNCTION popen( path ) RETURNS path;

-- Computes radius of circle.
-- `radius(circle '<(0,0),2>') → 2`
CREATE FUNCTION radius( circle ) RETURNS double precision;

-- Computes slope of a line drawn through the two points.
-- `slope(point '(0,0)', point '(2,1)') → 0.5`
CREATE FUNCTION slope( point, point ) RETURNS double precision;

-- Computes horizontal size of box.
-- `width(box '(1,2),(0,0)') → 1`
CREATE FUNCTION width( box ) RETURNS double precision;

-- Computes box inscribed within the circle.
-- `box(circle '<(0,0),2>') → (1.414213562373095,1.414213562373095),​(-1.414213562373095,-1.414213562373095)`
CREATE FUNCTION box( circle ) RETURNS box;

-- Converts point to empty box.
-- `box(point '(1,0)') → (1,0),(1,0)`
CREATE FUNCTION box( point ) RETURNS box;

-- Converts any two corner points to box.
-- `box(point '(0,1)', point '(1,0)') → (1,1),(0,0)`
CREATE FUNCTION box( point, point ) RETURNS box;

-- Computes bounding box of polygon.
-- `box(polygon '((0,0),(1,1),(2,0))') → (2,1),(0,0)`
CREATE FUNCTION box( polygon ) RETURNS box;

-- Computes bounding box of two boxes.
-- `bound_box(box '(1,1),(0,0)', box '(4,4),(3,3)') → (4,4),(0,0)`
CREATE FUNCTION bound_box( box, box ) RETURNS box;

-- Computes smallest circle enclosing box.
-- `circle(box '(1,1),(0,0)') → <(0.5,0.5),0.7071067811865476>`
CREATE FUNCTION circle( box ) RETURNS circle;

-- Constructs circle from center and radius.
-- `circle(point '(0,0)', 2.0) → <(0,0),2>`
CREATE FUNCTION circle( point, double precision ) RETURNS circle;

-- Converts polygon to circle. The circle's center is the mean of the positions of the polygon's points, and the radius is the average distance of the polygon's points from that center.
-- `circle(polygon '((0,0),(1,3),(2,0))') → <(1,1),1.6094757082487299>`
CREATE FUNCTION circle( polygon ) RETURNS circle;

-- Converts two points to the line through them.
-- `line(point '(-1,0)', point '(1,0)') → {0,-1,0}`
CREATE FUNCTION line( point, point ) RETURNS line;

-- Extracts box's diagonal as a line segment.
-- `lseg(box '(1,0),(-1,0)') → [(1,0),(-1,0)]`
CREATE FUNCTION lseg( box ) RETURNS lseg;

-- Constructs line segment from two endpoints.
-- `lseg(point '(-1,0)', point '(1,0)') → [(-1,0),(1,0)]`
CREATE FUNCTION lseg( point, point ) RETURNS lseg;

-- Converts polygon to a closed path with the same list of points.
-- `path(polygon '((0,0),(1,1),(2,0))') → ((0,0),(1,1),(2,0))`
CREATE FUNCTION path( polygon ) RETURNS path;

-- Constructs point from its coordinates.
-- `point(23.4, -44.5) → (23.4,-44.5)`
CREATE FUNCTION point( double precision, double precision ) RETURNS point;

-- Computes center of box.
-- `point(box '(1,0),(-1,0)') → (0,0)`
CREATE FUNCTION point( box ) RETURNS point;

-- Computes center of circle.
-- `point(circle '<(0,0),2>') → (0,0)`
CREATE FUNCTION point( circle ) RETURNS point;

-- Computes center of line segment.
-- `point(lseg '[(-1,0),(1,0)]') → (0,0)`
CREATE FUNCTION point( lseg ) RETURNS point;

-- Computes center of polygon (the mean of the positions of the polygon's points).
-- `point(polygon '((0,0),(1,1),(2,0))') → (1,0.3333333333333333)`
CREATE FUNCTION point( polygon ) RETURNS point;

-- Converts box to a 4-point polygon.
-- `polygon(box '(1,1),(0,0)') → ((0,0),(0,1),(1,1),(1,0))`
CREATE FUNCTION polygon( box ) RETURNS polygon;

-- Converts circle to a 12-point polygon.
CREATE FUNCTION polygon( circle ) RETURNS polygon;

-- Converts circle to an n-point polygon.
-- `polygon(4, circle '<(3,0),1>') → ((2,0),​(3,1),​(4,1.2246063538223773e-16),​(3,-1))`
CREATE FUNCTION polygon( integer, circle ) RETURNS polygon;

-- Converts closed path to a polygon with the same list of points.
-- `polygon(path '((0,0),(1,1),(2,0))') → ((0,0),(1,1),(2,0))`
CREATE FUNCTION polygon( path ) RETURNS polygon;
