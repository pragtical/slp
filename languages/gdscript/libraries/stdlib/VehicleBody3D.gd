## A 3D physics body that simulates the behavior of a car.
class VehicleBody3D extends RigidBody3D:

  ## Slows down the vehicle by applying a braking force. The vehicle is only slowed down if the wheels are in contact with a surface. The force you need to apply to adequately slow down your vehicle depends on the `RigidBody3D.mass` of the vehicle. For a vehicle with a mass set to 1000, try a value in the 25 - 30 range for hard braking.
  var brake: float

  ## Accelerates the vehicle by applying an engine force. The vehicle is only sped up if the wheels that have `VehicleWheel3D.use_as_traction` set to `true` and are in contact with a surface. The `RigidBody3D.mass` of the vehicle has an effect on the acceleration of the vehicle. For a vehicle with a mass set to 1000, try a value in the 25 - 50 range for acceleration.
  var engine_force: float

  ## Overrides `RigidBody3D.mass` on `VehicleBody3D`. Defaults to `40.0`.
  var mass: float

  ## The steering angle for the vehicle. Setting this to a non-zero value will result in the vehicle turning when it's moving. Wheels that have `VehicleWheel3D.use_as_steering` set to `true` will automatically be rotated.
  var steering: float
