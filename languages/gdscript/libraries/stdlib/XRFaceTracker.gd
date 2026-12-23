## A tracked face.
class XRFaceTracker extends XRTracker:

  ## Returns the requested face blend shape weight.
  func get_blend_shape(blend_shape: int) -> float: pass

  ## Sets a face blend shape weight.
  func set_blend_shape(blend_shape: int, weight: float) -> void: pass

  ## The array of face blend shape weights with indices corresponding to the `BlendShapeEntry` enum.
  var blend_shapes: PackedFloat32Array

  ## Overrides `XRTracker.type` on `XRFaceTracker`. Defaults to `64`.
  var type: int

  ## Right eye looks outwards.
  const FT_EYE_LOOK_OUT_RIGHT = 0

  ## Right eye looks inwards.
  const FT_EYE_LOOK_IN_RIGHT = 1

  ## Right eye looks upwards.
  const FT_EYE_LOOK_UP_RIGHT = 2

  ## Right eye looks downwards.
  const FT_EYE_LOOK_DOWN_RIGHT = 3

  ## Left eye looks outwards.
  const FT_EYE_LOOK_OUT_LEFT = 4

  ## Left eye looks inwards.
  const FT_EYE_LOOK_IN_LEFT = 5

  ## Left eye looks upwards.
  const FT_EYE_LOOK_UP_LEFT = 6

  ## Left eye looks downwards.
  const FT_EYE_LOOK_DOWN_LEFT = 7

  ## Closes the right eyelid.
  const FT_EYE_CLOSED_RIGHT = 8

  ## Closes the left eyelid.
  const FT_EYE_CLOSED_LEFT = 9

  ## Squeezes the right eye socket muscles.
  const FT_EYE_SQUINT_RIGHT = 10

  ## Squeezes the left eye socket muscles.
  const FT_EYE_SQUINT_LEFT = 11

  ## Right eyelid widens beyond relaxed.
  const FT_EYE_WIDE_RIGHT = 12

  ## Left eyelid widens beyond relaxed.
  const FT_EYE_WIDE_LEFT = 13

  ## Dilates the right eye pupil.
  const FT_EYE_DILATION_RIGHT = 14

  ## Dilates the left eye pupil.
  const FT_EYE_DILATION_LEFT = 15

  ## Constricts the right eye pupil.
  const FT_EYE_CONSTRICT_RIGHT = 16

  ## Constricts the left eye pupil.
  const FT_EYE_CONSTRICT_LEFT = 17

  ## Right eyebrow pinches in.
  const FT_BROW_PINCH_RIGHT = 18

  ## Left eyebrow pinches in.
  const FT_BROW_PINCH_LEFT = 19

  ## Outer right eyebrow pulls down.
  const FT_BROW_LOWERER_RIGHT = 20

  ## Outer left eyebrow pulls down.
  const FT_BROW_LOWERER_LEFT = 21

  ## Inner right eyebrow pulls up.
  const FT_BROW_INNER_UP_RIGHT = 22

  ## Inner left eyebrow pulls up.
  const FT_BROW_INNER_UP_LEFT = 23

  ## Outer right eyebrow pulls up.
  const FT_BROW_OUTER_UP_RIGHT = 24

  ## Outer left eyebrow pulls up.
  const FT_BROW_OUTER_UP_LEFT = 25

  ## Right side face sneers.
  const FT_NOSE_SNEER_RIGHT = 26

  ## Left side face sneers.
  const FT_NOSE_SNEER_LEFT = 27

  ## Right side nose canal dilates.
  const FT_NASAL_DILATION_RIGHT = 28

  ## Left side nose canal dilates.
  const FT_NASAL_DILATION_LEFT = 29

  ## Right side nose canal constricts.
  const FT_NASAL_CONSTRICT_RIGHT = 30

  ## Left side nose canal constricts.
  const FT_NASAL_CONSTRICT_LEFT = 31

  ## Raises the right side cheek.
  const FT_CHEEK_SQUINT_RIGHT = 32

  ## Raises the left side cheek.
  const FT_CHEEK_SQUINT_LEFT = 33

  ## Puffs the right side cheek.
  const FT_CHEEK_PUFF_RIGHT = 34

  ## Puffs the left side cheek.
  const FT_CHEEK_PUFF_LEFT = 35

  ## Sucks in the right side cheek.
  const FT_CHEEK_SUCK_RIGHT = 36

  ## Sucks in the left side cheek.
  const FT_CHEEK_SUCK_LEFT = 37

  ## Opens jawbone.
  const FT_JAW_OPEN = 38

  ## Closes the mouth.
  const FT_MOUTH_CLOSED = 39

  ## Pushes jawbone right.
  const FT_JAW_RIGHT = 40

  ## Pushes jawbone left.
  const FT_JAW_LEFT = 41

  ## Pushes jawbone forward.
  const FT_JAW_FORWARD = 42

  ## Pushes jawbone backward.
  const FT_JAW_BACKWARD = 43

  ## Flexes jaw muscles.
  const FT_JAW_CLENCH = 44

  ## Raises the jawbone.
  const FT_JAW_MANDIBLE_RAISE = 45

  ## Upper right lip part tucks in the mouth.
  const FT_LIP_SUCK_UPPER_RIGHT = 46

  ## Upper left lip part tucks in the mouth.
  const FT_LIP_SUCK_UPPER_LEFT = 47

  ## Lower right lip part tucks in the mouth.
  const FT_LIP_SUCK_LOWER_RIGHT = 48

  ## Lower left lip part tucks in the mouth.
  const FT_LIP_SUCK_LOWER_LEFT = 49

  ## Right lip corner folds into the mouth.
  const FT_LIP_SUCK_CORNER_RIGHT = 50

  ## Left lip corner folds into the mouth.
  const FT_LIP_SUCK_CORNER_LEFT = 51

  ## Upper right lip part pushes into a funnel.
  const FT_LIP_FUNNEL_UPPER_RIGHT = 52

  ## Upper left lip part pushes into a funnel.
  const FT_LIP_FUNNEL_UPPER_LEFT = 53

  ## Lower right lip part pushes into a funnel.
  const FT_LIP_FUNNEL_LOWER_RIGHT = 54

  ## Lower left lip part pushes into a funnel.
  const FT_LIP_FUNNEL_LOWER_LEFT = 55

  ## Upper right lip part pushes outwards.
  const FT_LIP_PUCKER_UPPER_RIGHT = 56

  ## Upper left lip part pushes outwards.
  const FT_LIP_PUCKER_UPPER_LEFT = 57

  ## Lower right lip part pushes outwards.
  const FT_LIP_PUCKER_LOWER_RIGHT = 58

  ## Lower left lip part pushes outwards.
  const FT_LIP_PUCKER_LOWER_LEFT = 59

  ## Upper right part of the lip pulls up.
  const FT_MOUTH_UPPER_UP_RIGHT = 60

  ## Upper left part of the lip pulls up.
  const FT_MOUTH_UPPER_UP_LEFT = 61

  ## Lower right part of the lip pulls up.
  const FT_MOUTH_LOWER_DOWN_RIGHT = 62

  ## Lower left part of the lip pulls up.
  const FT_MOUTH_LOWER_DOWN_LEFT = 63

  ## Upper right lip part pushes in the cheek.
  const FT_MOUTH_UPPER_DEEPEN_RIGHT = 64

  ## Upper left lip part pushes in the cheek.
  const FT_MOUTH_UPPER_DEEPEN_LEFT = 65

  ## Moves upper lip right.
  const FT_MOUTH_UPPER_RIGHT = 66

  ## Moves upper lip left.
  const FT_MOUTH_UPPER_LEFT = 67

  ## Moves lower lip right.
  const FT_MOUTH_LOWER_RIGHT = 68

  ## Moves lower lip left.
  const FT_MOUTH_LOWER_LEFT = 69

  ## Right lip corner pulls diagonally up and out.
  const FT_MOUTH_CORNER_PULL_RIGHT = 70

  ## Left lip corner pulls diagonally up and out.
  const FT_MOUTH_CORNER_PULL_LEFT = 71

  ## Right corner lip slants up.
  const FT_MOUTH_CORNER_SLANT_RIGHT = 72

  ## Left corner lip slants up.
  const FT_MOUTH_CORNER_SLANT_LEFT = 73

  ## Right corner lip pulls down.
  const FT_MOUTH_FROWN_RIGHT = 74

  ## Left corner lip pulls down.
  const FT_MOUTH_FROWN_LEFT = 75

  ## Mouth corner lip pulls out and down.
  const FT_MOUTH_STRETCH_RIGHT = 76

  ## Mouth corner lip pulls out and down.
  const FT_MOUTH_STRETCH_LEFT = 77

  ## Right lip corner is pushed backwards.
  const FT_MOUTH_DIMPLE_RIGHT = 78

  ## Left lip corner is pushed backwards.
  const FT_MOUTH_DIMPLE_LEFT = 79

  ## Raises and slightly pushes out the upper mouth.
  const FT_MOUTH_RAISER_UPPER = 80

  ## Raises and slightly pushes out the lower mouth.
  const FT_MOUTH_RAISER_LOWER = 81

  ## Right side lips press and flatten together vertically.
  const FT_MOUTH_PRESS_RIGHT = 82

  ## Left side lips press and flatten together vertically.
  const FT_MOUTH_PRESS_LEFT = 83

  ## Right side lips squeeze together horizontally.
  const FT_MOUTH_TIGHTENER_RIGHT = 84

  ## Left side lips squeeze together horizontally.
  const FT_MOUTH_TIGHTENER_LEFT = 85

  ## Tongue visibly sticks out of the mouth.
  const FT_TONGUE_OUT = 86

  ## Tongue points upwards.
  const FT_TONGUE_UP = 87

  ## Tongue points downwards.
  const FT_TONGUE_DOWN = 88

  ## Tongue points right.
  const FT_TONGUE_RIGHT = 89

  ## Tongue points left.
  const FT_TONGUE_LEFT = 90

  ## Sides of the tongue funnel, creating a roll.
  const FT_TONGUE_ROLL = 91

  ## Tongue arches up then down inside the mouth.
  const FT_TONGUE_BLEND_DOWN = 92

  ## Tongue arches down then up inside the mouth.
  const FT_TONGUE_CURL_UP = 93

  ## Tongue squishes together and thickens.
  const FT_TONGUE_SQUISH = 94

  ## Tongue flattens and thins out.
  const FT_TONGUE_FLAT = 95

  ## Tongue tip rotates clockwise, with the rest following gradually.
  const FT_TONGUE_TWIST_RIGHT = 96

  ## Tongue tip rotates counter-clockwise, with the rest following gradually.
  const FT_TONGUE_TWIST_LEFT = 97

  ## Inner mouth throat closes.
  const FT_SOFT_PALATE_CLOSE = 98

  ## The Adam's apple visibly swallows.
  const FT_THROAT_SWALLOW = 99

  ## Right side neck visibly flexes.
  const FT_NECK_FLEX_RIGHT = 100

  ## Left side neck visibly flexes.
  const FT_NECK_FLEX_LEFT = 101

  ## Closes both eye lids.
  const FT_EYE_CLOSED = 102

  ## Widens both eye lids.
  const FT_EYE_WIDE = 103

  ## Squints both eye lids.
  const FT_EYE_SQUINT = 104

  ## Dilates both pupils.
  const FT_EYE_DILATION = 105

  ## Constricts both pupils.
  const FT_EYE_CONSTRICT = 106

  ## Pulls the right eyebrow down and in.
  const FT_BROW_DOWN_RIGHT = 107

  ## Pulls the left eyebrow down and in.
  const FT_BROW_DOWN_LEFT = 108

  ## Pulls both eyebrows down and in.
  const FT_BROW_DOWN = 109

  ## Right brow appears worried.
  const FT_BROW_UP_RIGHT = 110

  ## Left brow appears worried.
  const FT_BROW_UP_LEFT = 111

  ## Both brows appear worried.
  const FT_BROW_UP = 112

  ## Entire face sneers.
  const FT_NOSE_SNEER = 113

  ## Both nose canals dilate.
  const FT_NASAL_DILATION = 114

  ## Both nose canals constrict.
  const FT_NASAL_CONSTRICT = 115

  ## Puffs both cheeks.
  const FT_CHEEK_PUFF = 116

  ## Sucks in both cheeks.
  const FT_CHEEK_SUCK = 117

  ## Raises both cheeks.
  const FT_CHEEK_SQUINT = 118

  ## Tucks in the upper lips.
  const FT_LIP_SUCK_UPPER = 119

  ## Tucks in the lower lips.
  const FT_LIP_SUCK_LOWER = 120

  ## Tucks in both lips.
  const FT_LIP_SUCK = 121

  ## Funnels in the upper lips.
  const FT_LIP_FUNNEL_UPPER = 122

  ## Funnels in the lower lips.
  const FT_LIP_FUNNEL_LOWER = 123

  ## Funnels in both lips.
  const FT_LIP_FUNNEL = 124

  ## Upper lip part pushes outwards.
  const FT_LIP_PUCKER_UPPER = 125

  ## Lower lip part pushes outwards.
  const FT_LIP_PUCKER_LOWER = 126

  ## Lips push outwards.
  const FT_LIP_PUCKER = 127

  ## Raises the upper lips.
  const FT_MOUTH_UPPER_UP = 128

  ## Lowers the lower lips.
  const FT_MOUTH_LOWER_DOWN = 129

  ## Mouth opens, revealing teeth.
  const FT_MOUTH_OPEN = 130

  ## Moves mouth right.
  const FT_MOUTH_RIGHT = 131

  ## Moves mouth left.
  const FT_MOUTH_LEFT = 132

  ## Right side of the mouth smiles.
  const FT_MOUTH_SMILE_RIGHT = 133

  ## Left side of the mouth smiles.
  const FT_MOUTH_SMILE_LEFT = 134

  ## Mouth expresses a smile.
  const FT_MOUTH_SMILE = 135

  ## Right side of the mouth expresses sadness.
  const FT_MOUTH_SAD_RIGHT = 136

  ## Left side of the mouth expresses sadness.
  const FT_MOUTH_SAD_LEFT = 137

  ## Mouth expresses sadness.
  const FT_MOUTH_SAD = 138

  ## Mouth stretches.
  const FT_MOUTH_STRETCH = 139

  ## Lip corners dimple.
  const FT_MOUTH_DIMPLE = 140

  ## Mouth tightens.
  const FT_MOUTH_TIGHTENER = 141

  ## Mouth presses together.
  const FT_MOUTH_PRESS = 142

  ## Represents the size of the `BlendShapeEntry` enum.
  const FT_MAX = 143
