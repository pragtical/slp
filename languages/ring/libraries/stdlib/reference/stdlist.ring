load "stdlist.ring"

# Create an instance with `new List` after loading `stdlist.ring`.
class List from StdBase

  # Call `List.Init(x)` on a `List` instance.
  func Init x

  # Call `List.Add(x)` on a `List` instance.
  func Add x

  # Call `List.Delete(x)` on a `List` instance.
  func Delete x

  # Call `List.Item(x)` on a `List` instance.
  func Item x

  # Call `List.First()` on a `List` instance.
  func First

  # Call `List.Last()` on a `List` instance.
  func Last

  # Call `List.Set(nIndex,Value)` on a `List` instance.
  func Set nIndex,Value

  # Call `List.Find(value)` on a `List` instance.
  func Find value

  # Call `List.FindinColumn(nCol,value)` on a `List` instance.
  func FindinColumn nCol,value

  # Call `List.Sort()` on a `List` instance.
  func Sort

  # Call `List.Reverse()` on a `List` instance.
  func Reverse

  # Call `List.Insert(nIndex,Item)` on a `List` instance.
  func Insert nIndex,Item

  # Call `List.operator(cOperator,Para)` on a `List` instance.
  func operator cOperator,Para

  # Call `List.swap(nItem1,nItem2)` on a `List` instance.
  func swap nItem1,nItem2
