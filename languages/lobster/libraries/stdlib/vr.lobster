// initializes VR mode. returns true if a hmd was found and initialized
def vr.init() -> int:

// starts rendering for an eye. call for each eye, followed by drawing the world as normal. replaces gl.perspective
def vr.start_eye(isright: int, znear: float, zfar: float):

// starts VR by updating hmd & controller poses
def vr.start():

// finishes vr rendering by compositing (and distorting) both eye renders to the screen
def vr.finish():

// sets the texture for an eye (like gl.set_primitive_texture). call after vr.finish. can be used to render the non-VR display
def vr.set_eye_texture(unit: int, isright: int):

// returns the number of motion controllers in the system
def vr.num_motion_controllers() -> int:

// returns if motion controller n is tracking
def vr.motioncontrollerstracking(n: int) -> int:

// sets up the transform ready to render controller n. if there is no controller n (or it is currently not tracking) the identity transform is used
def vr.motion_controller(n: int):

// returns the mesh for motion controller n, or nil if not available
def vr.create_motion_controller_mesh(n: int) -> resource<mesh>?:

// returns the button state for motion controller n. isdown: >= 1, wentdown: == 1, wentup: == 0, isup: <= 0. buttons are: system, menu, grip, trigger, touchpad
def vr.motion_controller_button(n: int, button: string) -> int:

// returns one of the vectors for motion controller n. 0 = left, 1 = up, 2 = fwd, 4 = pos. These are in Y up space.
def vr.motion_controller_vec(n: int, i: int) -> float3:

// returns one of the vectors for hmd pose. 0 = left, 1 = up, 2 = fwd, 4 = pos. These are in Y up space.
def vr.hmd_vec(i: int) -> float3:
