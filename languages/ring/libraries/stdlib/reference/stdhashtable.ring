load "stdhashtable.ring"

# Create an instance with `new hashtable` after loading `stdhashtable.ring`.
class hashtable from list

  # Call `hashtable.Init(x)` on a `hashtable` instance.
  func Init x

  # Call `hashtable.Add(cKey,cValue)` on a `hashtable` instance.
  func Add cKey,cValue

  # Call `hashtable.Set(cKey,cValue)` on a `hashtable` instance.
  func Set cKey,cValue

  # Call `hashtable.GetValue(cKey)` on a `hashtable` instance.
  func GetValue cKey

  # Call `hashtable.Contains(cKey)` on a `hashtable` instance.
  func Contains cKey

  # Call `hashtable.Index(cKey)` on a `hashtable` instance.
  func Index cKey
