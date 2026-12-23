# A pointer's tool and what it measures, as W3C Pointer Events name it: a
# force from 0 to 1, a contact's size in pixels, a pen's tilts (-90 to 90)
# and twist (0 to 359, clockwise) in degrees and its barrel's pressure
# (-1 to 1). A force is 0 unless pressed. A value its device does not
# report is that standard's default: a force of 0.5, a size of 1, an angle 0.
# Pattern match on `Tool.Mouse{}`, `Tool.Finger{force: F32, width: F32, height: F32}`, `Tool.Pen{force: F32, tangential: F32, tilt_x: F32, tilt_y: F32, twist: F32}`.
type Tool is Data:
