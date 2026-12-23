/// Qualify names in `std` after including `<algorithm>`.
namespace std {
  /// Searches the range [first, last) for two consecutive equal elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_find)
  ForwardIt adjacent_find(ForwardIt first, ForwardIt last);
  /// Searches the range [first, last) for two consecutive equal elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_find)
  ForwardIt adjacent_find(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Searches the range [first, last) for two consecutive equal elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_find)
  ForwardIt adjacent_find(ForwardIt first, ForwardIt last, BinaryPred p);
  /// Searches the range [first, last) for two consecutive equal elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/adjacent_find)
  ForwardIt adjacent_find(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, BinaryPred p);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool all_of(InputIt first, InputIt last, UnaryPred p);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool all_of(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool any_of(InputIt first, InputIt last, UnaryPred p);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool any_of(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Checks if an element equivalent to value appears within the partitioned range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/binary_search)
  bool binary_search(ForwardIt first, ForwardIt last, const T& value);
  /// Checks if an element equivalent to value appears within the partitioned range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/binary_search)
  bool binary_search(ForwardIt first, ForwardIt last, const T& value, Compare comp);
  /// If the value of v is within [lo, hi], returns v; otherwise returns the nearest boundary.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/clamp)
  const T& clamp(const T& v, const T& lo, const T& hi);
  /// If the value of v is within [lo, hi], returns v; otherwise returns the nearest boundary.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/clamp)
  const T& clamp(const T& v, const T& lo, const T& hi, Compare comp);
  /// Copies the elements in the range, defined by [first, last), to another range beginning at d_first (copy destination range).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy)
  OutputIt copy(InputIt first, InputIt last, OutputIt d_first);
  /// Copies the elements in the range, defined by [first, last), to another range beginning at d_first (copy destination range).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy)
  ForwardIt2 copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first);
  /// Copies the elements from the range [first, last) to another range ending at d_last. The elements are copied in reverse order (the last element is copied first), but their relative order is preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy_backward)
  BidirIt2 copy_backward(BidirIt1 first, BidirIt1 last, BidirIt2 d_last);
  /// Copies the elements in the range, defined by [first, last), to another range beginning at d_first (copy destination range).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy)
  OutputIt copy_if(InputIt first, InputIt last, OutputIt d_first, UnaryPred pred);
  /// Copies the elements in the range, defined by [first, last), to another range beginning at d_first (copy destination range).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy)
  ForwardIt2 copy_if(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, UnaryPred pred);
  /// Copies exactly count values from the range beginning at first to the range beginning at result. Formally, for each integer i in [​0​, count), performs *(result + i) = *(first + i).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy_n)
  OutputIt copy_n(InputIt first, Size count, OutputIt result);
  /// Copies exactly count values from the range beginning at first to the range beginning at result. Formally, for each integer i in [​0​, count), performs *(result + i) = *(first + i).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/copy_n)
  ForwardIt2 copy_n(ExecutionPolicy&& policy, ForwardIt1 first, Size count, ForwardIt2 result);
  /// Returns the number of elements in the range [first, last) satisfying specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/count)
  typename std::iterator_traits<InputIt>::difference_type count(InputIt first, InputIt last, const T& value);
  /// Returns the number of elements in the range [first, last) satisfying specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/count)
  typename std::iterator_traits<ForwardIt>::difference_type count(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, const T& value);
  /// Returns the number of elements in the range [first, last) satisfying specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/count)
  typename std::iterator_traits<InputIt>::difference_type count_if(InputIt first, InputIt last, UnaryPred p);
  /// Returns the number of elements in the range [first, last) satisfying specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/count)
  typename std::iterator_traits<ForwardIt>::difference_type count_if(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(InputIt1 first1, InputIt1 last1, InputIt2 first2);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(InputIt1 first1, InputIt1 last1, InputIt2 first2, BinaryPred p);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, BinaryPred p);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, BinaryPred p);
  /// Checks whether [first1, last1) and a range starting from first2 are equal:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal)
  bool equal(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, BinaryPred p);
  /// Returns a range containing all elements equivalent to value in the partitioned range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal_range)
  std::pair<ForwardIt, ForwardIt> equal_range(ForwardIt first, ForwardIt last, const T& value);
  /// Returns a range containing all elements equivalent to value in the partitioned range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/equal_range)
  std::pair<ForwardIt, ForwardIt> equal_range(ForwardIt first, ForwardIt last, const T& value, Compare comp);
  /// Assigns the given value to all elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/fill)
  void fill(ForwardIt first, ForwardIt last, const T& value);
  /// Assigns the given value to all elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/fill)
  void fill(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, const T& value);
  /// Assigns the given value to the first count elements in the range beginning at first if count > 0. Does nothing otherwise.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/fill_n)
  OutputIt fill_n(OutputIt first, Size count, const T& value);
  /// Assigns the given value to the first count elements in the range beginning at first if count > 0. Does nothing otherwise.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/fill_n)
  ForwardIt fill_n(ExecutionPolicy&& policy, ForwardIt first, Size count, const T& value);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  InputIt find(InputIt first, InputIt last, const T& value);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  ForwardIt find(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, const T& value);
  /// Searches for the last occurrence of the sequence [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_end)
  ForwardIt1 find_end(ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last);
  /// Searches for the last occurrence of the sequence [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_end)
  ForwardIt1 find_end(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last);
  /// Searches for the last occurrence of the sequence [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_end)
  ForwardIt1 find_end(ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last, BinaryPred p);
  /// Searches for the last occurrence of the sequence [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_end)
  ForwardIt1 find_end(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last, BinaryPred p);
  /// Searches the range [first, last) for any of the elements in the range [s_first, s_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_first_of)
  InputIt find_first_of(InputIt first, InputIt last, ForwardIt s_first, ForwardIt s_last);
  /// Searches the range [first, last) for any of the elements in the range [s_first, s_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_first_of)
  ForwardIt1 find_first_of(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last);
  /// Searches the range [first, last) for any of the elements in the range [s_first, s_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_first_of)
  InputIt find_first_of(InputIt first, InputIt last, ForwardIt s_first, ForwardIt s_last, BinaryPred p);
  /// Searches the range [first, last) for any of the elements in the range [s_first, s_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find_first_of)
  ForwardIt1 find_first_of(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt last, ForwardIt2 s_first, ForwardIt2 s_last, BinaryPred p);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  InputIt find_if(InputIt first, InputIt last, UnaryPred p);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  ForwardIt find_if(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  InputIt find_if_not(InputIt first, InputIt last, UnaryPred q);
  /// Returns an iterator to the first element in the range [first, last) that satisfies specific criteria (or last if there is no such iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/find)
  ForwardIt find_if_not(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred q);
  /// Applies the given function object f to the result of dereferencing every iterator in the range [first, last). If f returns a result, the result is ignored.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/for_each)
  UnaryFunc for_each(InputIt first, InputIt last, UnaryFunc f);
  /// Applies the given function object f to the result of dereferencing every iterator in the range [first, last). If f returns a result, the result is ignored.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/for_each)
  void for_each(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryFunc f);
  /// Applies the given function object f to the result of dereferencing every iterator in the range [first, first + n). If f returns a result, the result is ignored.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/for_each_n)
  InputIt for_each_n(InputIt first, Size n, UnaryFunc f);
  /// Applies the given function object f to the result of dereferencing every iterator in the range [first, first + n). If f returns a result, the result is ignored.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/for_each_n)
  ForwardIt for_each_n(ExecutionPolicy&& policy, ForwardIt first, Size n, UnaryFunc f);
  /// Assigns each element in range [first, last) a value generated by the given function object g.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/generate)
  void generate(ForwardIt first, ForwardIt last, Generator g);
  /// Assigns each element in range [first, last) a value generated by the given function object g.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/generate)
  void generate(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Generator g);
  /// Assigns values, generated by given function object g, to the first count elements in the range beginning at first, if count > 0. Does nothing otherwise.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/generate_n)
  OutputIt generate_n(OutputIt first, Size count, Generator g);
  /// Assigns values, generated by given function object g, to the first count elements in the range beginning at first, if count > 0. Does nothing otherwise.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/generate_n)
  ForwardIt generate_n(ExecutionPolicy&& policy, ForwardIt first, Size count, Generator g);
  /// Returns true if the sorted range [first2, last2) is a subsequence of the sorted range [first1, last1) (a subsequence need not be contiguous).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/includes)
  bool includes(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2);
  /// Returns true if the sorted range [first2, last2) is a subsequence of the sorted range [first1, last1) (a subsequence need not be contiguous).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/includes)
  bool includes(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2);
  /// Returns true if the sorted range [first2, last2) is a subsequence of the sorted range [first1, last1) (a subsequence need not be contiguous).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/includes)
  bool includes(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, Compare comp);
  /// Returns true if the sorted range [first2, last2) is a subsequence of the sorted range [first1, last1) (a subsequence need not be contiguous).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/includes)
  bool includes(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, Compare comp);
  /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inplace_merge)
  void inplace_merge(BidirIt first, BidirIt middle, BidirIt last);
  /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inplace_merge)
  void inplace_merge(ExecutionPolicy&& policy, BidirIt first, BidirIt middle, BidirIt last);
  /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inplace_merge)
  void inplace_merge(BidirIt first, BidirIt middle, BidirIt last, Compare comp);
  /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/inplace_merge)
  void inplace_merge(ExecutionPolicy&& policy, BidirIt first, BidirIt middle, BidirIt last, Compare comp);
  /// Checks whether [first, last) is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap)
  bool is_heap(RandomIt first, RandomIt last);
  /// Checks whether [first, last) is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap)
  bool is_heap(ExecutionPolicy&& policy, RandomIt first, RandomIt last);
  /// Checks whether [first, last) is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap)
  bool is_heap(RandomIt first, RandomIt last, Compare comp);
  /// Checks whether [first, last) is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap)
  bool is_heap(ExecutionPolicy&& policy, RandomIt first, RandomIt last, Compare comp);
  /// Examines the range [first, last) and finds the largest range beginning at first which is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap_until)
  RandomIt is_heap_until(RandomIt first, RandomIt last);
  /// Examines the range [first, last) and finds the largest range beginning at first which is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap_until)
  RandomIt is_heap_until(ExecutionPolicy&& policy, RandomIt first, RandomIt last);
  /// Examines the range [first, last) and finds the largest range beginning at first which is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap_until)
  RandomIt is_heap_until(RandomIt first, RandomIt last, Compare comp);
  /// Examines the range [first, last) and finds the largest range beginning at first which is a heap.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_heap_until)
  RandomIt is_heap_until(ExecutionPolicy&& policy, RandomIt first, RandomIt last, Compare comp);
  /// Checks whether [first, last) is partitioned by the predicate p: all elements satisfy p appear before all elements that do not.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_partitioned)
  bool is_partitioned(InputIt first, InputIt last, UnaryPred p);
  /// Checks whether [first, last) is partitioned by the predicate p: all elements satisfy p appear before all elements that do not.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_partitioned)
  bool is_partitioned(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Checks whether [first1, last1) is a permutation of a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_permutation)
  bool is_permutation(ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2);
  /// Checks whether [first1, last1) is a permutation of a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_permutation)
  bool is_permutation(ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, BinaryPredicate p);
  /// Checks whether [first1, last1) is a permutation of a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_permutation)
  bool is_permutation(ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2);
  /// Checks whether [first1, last1) is a permutation of a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_permutation)
  bool is_permutation(ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, BinaryPredicate p);
  /// Checks if the elements in range [first, last) are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted)
  bool is_sorted(ForwardIt first, ForwardIt last);
  /// Checks if the elements in range [first, last) are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted)
  bool is_sorted(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Checks if the elements in range [first, last) are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted)
  bool is_sorted(ForwardIt first, ForwardIt last, Compare comp);
  /// Checks if the elements in range [first, last) are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted)
  bool is_sorted(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Compare comp);
  /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted_until)
  ForwardIt is_sorted_until(ForwardIt first, ForwardIt last);
  /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted_until)
  ForwardIt is_sorted_until(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted_until)
  ForwardIt is_sorted_until(ForwardIt first, ForwardIt last, Compare comp);
  /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_sorted_until)
  ForwardIt is_sorted_until(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Compare comp);
  /// Swaps the values of the elements the given iterators are pointing to.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/iter_swap)
  void iter_swap(ForwardIt1 a, ForwardIt2 b);
  /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare)
  bool lexicographical_compare(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2);
  /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare)
  bool lexicographical_compare(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2);
  /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare)
  bool lexicographical_compare(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, Compare comp);
  /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare)
  bool lexicographical_compare(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, Compare comp);
  /// Lexicographically compares two ranges [first1, last1) and [first2, last2) using three-way comparison and produces a result of the strongest applicable comparison category type.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare_three_way)
  auto lexicographical_compare_three_way(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, Cmp comp);
  /// Lexicographically compares two ranges [first1, last1) and [first2, last2) using three-way comparison and produces a result of the strongest applicable comparison category type.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lexicographical_compare_three_way)
  auto lexicographical_compare_three_way(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2);
  /// Searches for the first element in the partitioned range [first, last) which is not ordered before value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lower_bound)
  ForwardIt lower_bound(ForwardIt first, ForwardIt last, const T& value);
  /// Searches for the first element in the partitioned range [first, last) which is not ordered before value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/lower_bound)
  ForwardIt lower_bound(ForwardIt first, ForwardIt last, const T& value, Compare comp);
  /// Constructs a heap in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/make_heap)
  void make_heap(RandomIt first, RandomIt last);
  /// Constructs a heap in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/make_heap)
  void make_heap(RandomIt first, RandomIt last, Compare comp);
  /// Returns the greater of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max)
  const T& max(const T& a, const T& b);
  /// Returns the greater of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max)
  const T& max(const T& a, const T& b, Compare comp);
  /// Returns the greater of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max)
  T max(std::initializer_list<T> ilist);
  /// Returns the greater of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max)
  T max(std::initializer_list<T> ilist, Compare comp);
  /// Finds the greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max_element)
  ForwardIt max_element(ForwardIt first, ForwardIt last);
  /// Finds the greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max_element)
  ForwardIt max_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Finds the greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max_element)
  ForwardIt max_element(ForwardIt first, ForwardIt last, Compare comp);
  /// Finds the greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/max_element)
  ForwardIt max_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Compare comp);
  /// Merges two sorted ranges [first1, last1) and [first2, last2) into one sorted range beginning at d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/merge)
  OutputIt merge(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first);
  /// Merges two sorted ranges [first1, last1) and [first2, last2) into one sorted range beginning at d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/merge)
  ForwardIt3 merge(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first);
  /// Merges two sorted ranges [first1, last1) and [first2, last2) into one sorted range beginning at d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/merge)
  OutputIt merge(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first, Compare comp);
  /// Merges two sorted ranges [first1, last1) and [first2, last2) into one sorted range beginning at d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/merge)
  ForwardIt3 merge(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first, Compare comp);
  /// Returns the smaller of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min)
  const T& min(const T& a, const T& b);
  /// Returns the smaller of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min)
  const T& min(const T& a, const T& b, Compare comp);
  /// Returns the smaller of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min)
  T min(std::initializer_list<T> ilist);
  /// Returns the smaller of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min)
  T min(std::initializer_list<T> ilist, Compare comp);
  /// Finds the smallest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min_element)
  ForwardIt min_element(ForwardIt first, ForwardIt last);
  /// Finds the smallest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min_element)
  ForwardIt min_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Finds the smallest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min_element)
  ForwardIt min_element(ForwardIt first, ForwardIt last, Compare comp);
  /// Finds the smallest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/min_element)
  ForwardIt min_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Compare comp);
  /// Returns the lowest and the greatest of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax)
  std::pair<const T&, const T&> minmax(const T& a, const T& b);
  /// Returns the lowest and the greatest of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax)
  std::pair<const T&, const T&> minmax(const T& a, const T& b, Compare comp);
  /// Returns the lowest and the greatest of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax)
  std::pair<T, T> minmax(std::initializer_list<T> ilist);
  /// Returns the lowest and the greatest of the given values.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax)
  std::pair<T, T> minmax(std::initializer_list<T> ilist, Compare comp);
  /// Finds the smallest and greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax_element)
  std::pair<ForwardIt, ForwardIt> minmax_element(ForwardIt first, ForwardIt last);
  /// Finds the smallest and greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax_element)
  std::pair<ForwardIt, ForwardIt> minmax_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Finds the smallest and greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax_element)
  std::pair<ForwardIt, ForwardIt> minmax_element(ForwardIt first, ForwardIt last, Compare comp);
  /// Finds the smallest and greatest element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/minmax_element)
  std::pair<ForwardIt, ForwardIt> minmax_element(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Compare comp);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<InputIt1, InputIt2> mismatch(InputIt1 first1, InputIt1 last1, InputIt2 first2);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<ForwardIt1, ForwardIt2> mismatch(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<InputIt1, InputIt2> mismatch(InputIt1 first1, InputIt1 last1, InputIt2 first2, BinaryPred p);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<ForwardIt1, ForwardIt2> mismatch(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, BinaryPred p);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<InputIt1, InputIt2> mismatch(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<ForwardIt1, ForwardIt2> mismatch(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<InputIt1, InputIt2> mismatch(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, BinaryPred p);
  /// Returns a pair of iterators to the first mismatching of elements from [first1, last1) and a range starting from first2:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/mismatch)
  std::pair<ForwardIt1, ForwardIt2> mismatch(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, BinaryPred p);
  /// Moves the elements from the range [first, last), to another range ending at d_last. The elements are moved in reverse order (the last element is moved first), but their relative order is preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/move_backward)
  BidirIt2 move_backward(BidirIt1 first, BidirIt1 last, BidirIt2 d_last);
  /// Permutes the range [first, last) into the next permutation. Returns true if such a “next permutation” exists; otherwise transforms the range into the lexicographically first permutation (as if by std::sort) and returns false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/next_permutation)
  bool next_permutation(BidirIt first, BidirIt last);
  /// Permutes the range [first, last) into the next permutation. Returns true if such a “next permutation” exists; otherwise transforms the range into the lexicographically first permutation (as if by std::sort) and returns false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/next_permutation)
  bool next_permutation(BidirIt first, BidirIt last, Compare comp);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool none_of(InputIt first, InputIt last, UnaryPred p);
  /// Checks if unary predicate p returns false for at least one element in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/all_any_none_of)
  bool none_of(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// nth_element rearranges elements in [first, last) such that after the rearrangement:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/nth_element)
  void nth_element(RandomIt first, RandomIt nth, RandomIt last);
  /// nth_element rearranges elements in [first, last) such that after the rearrangement:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/nth_element)
  void nth_element(ExecutionPolicy&& policy, RandomIt first, RandomIt nth, RandomIt last);
  /// nth_element rearranges elements in [first, last) such that after the rearrangement:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/nth_element)
  void nth_element(RandomIt first, RandomIt nth, RandomIt last, Compare comp);
  /// nth_element rearranges elements in [first, last) such that after the rearrangement:
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/nth_element)
  void nth_element(ExecutionPolicy&& policy, RandomIt first, RandomIt nth, RandomIt last, Compare comp);
  /// Rearranges elements such that the range [first, middle) contains the sorted middle − first smallest elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort)
  void partial_sort(RandomIt first, RandomIt middle, RandomIt last);
  /// Rearranges elements such that the range [first, middle) contains the sorted middle − first smallest elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort)
  void partial_sort(ExecutionPolicy&& policy, RandomIt first, RandomIt middle, RandomIt last);
  /// Rearranges elements such that the range [first, middle) contains the sorted middle − first smallest elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort)
  void partial_sort(RandomIt first, RandomIt middle, RandomIt last, Compare comp);
  /// Rearranges elements such that the range [first, middle) contains the sorted middle − first smallest elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort)
  void partial_sort(ExecutionPolicy&& policy, RandomIt first, RandomIt middle, RandomIt last, Compare comp);
  /// Sorts some of the elements in the range [first, last) in ascending order, storing the result in the range [d_first, d_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort_copy)
  RandomIt partial_sort_copy(InputIt first, InputIt last, RandomIt d_first, RandomIt d_last);
  /// Sorts some of the elements in the range [first, last) in ascending order, storing the result in the range [d_first, d_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort_copy)
  RandomIt partial_sort_copy(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, RandomIt d_first, RandomIt d_last);
  /// Sorts some of the elements in the range [first, last) in ascending order, storing the result in the range [d_first, d_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort_copy)
  RandomIt partial_sort_copy(InputIt first, InputIt last, RandomIt d_first, RandomIt d_last, Compare comp);
  /// Sorts some of the elements in the range [first, last) in ascending order, storing the result in the range [d_first, d_last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partial_sort_copy)
  RandomIt partial_sort_copy(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, RandomIt d_first, RandomIt d_last, Compare comp);
  /// Reorders the elements in the range [first, last) in such a way that all elements for which the predicate p returns true precede all elements for which predicate p returns false. Relative order of the elements is not preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partition)
  ForwardIt partition(ForwardIt first, ForwardIt last, UnaryPred p);
  /// Reorders the elements in the range [first, last) in such a way that all elements for which the predicate p returns true precede all elements for which predicate p returns false. Relative order of the elements is not preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partition)
  ForwardIt partition(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Copies the elements from the range [first, last) to two different ranges depending on the value returned by the predicate p. The elements that satisfy the predicate p are copied to the range beginning at d_first_true. The rest of the elements are copied to the range beginning at d_first_false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partition_copy)
  std::pair<OutputIt1, OutputIt2> partition_copy(InputIt first, InputIt last, OutputIt1 d_first_true, OutputIt2 d_first_false, UnaryPred p);
  /// Copies the elements from the range [first, last) to two different ranges depending on the value returned by the predicate p. The elements that satisfy the predicate p are copied to the range beginning at d_first_true. The rest of the elements are copied to the range beginning at d_first_false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partition_copy)
  std::pair<ForwardIt2, ForwardIt3> partition_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first_true, ForwardIt3 d_first_false, UnaryPred p);
  /// Examines the partitioned range [first, last) and locates the end of the first partition, that is, the first element that does not satisfy p or last if all elements satisfy p.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/partition_point)
  ForwardIt partition_point(ForwardIt first, ForwardIt last, UnaryPred p);
  /// Swaps the value in the position first and the value in the position last - 1 and makes the subrange [first, last - 1) into a heap. This has the effect of removing the first element from the heap [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/pop_heap)
  void pop_heap(RandomIt first, RandomIt last);
  /// Swaps the value in the position first and the value in the position last - 1 and makes the subrange [first, last - 1) into a heap. This has the effect of removing the first element from the heap [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/pop_heap)
  void pop_heap(RandomIt first, RandomIt last, Compare comp);
  /// Transforms the range [first, last) into the previous permutation. Returns true if such permutation exists, otherwise transforms the range into the last permutation (as if by std::sort followed by std::reverse) and returns false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/prev_permutation)
  bool prev_permutation(BidirIt first, BidirIt last);
  /// Transforms the range [first, last) into the previous permutation. Returns true if such permutation exists, otherwise transforms the range into the last permutation (as if by std::sort followed by std::reverse) and returns false.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/prev_permutation)
  bool prev_permutation(BidirIt first, BidirIt last, Compare comp);
  /// Inserts the element at the position last - 1 into the heap [first, last - 1). The heap after the insertion will be [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/push_heap)
  void push_heap(RandomIt first, RandomIt last);
  /// Inserts the element at the position last - 1 into the heap [first, last - 1). The heap after the insertion will be [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/push_heap)
  void push_heap(RandomIt first, RandomIt last, Compare comp);
  /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/random_shuffle)
  void random_shuffle(RandomIt first, RandomIt last);
  /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/random_shuffle)
  void random_shuffle(RandomIt first, RandomIt last, RandomFunc& r);
  /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/random_shuffle)
  void random_shuffle(RandomIt first, RandomIt last, RandomFunc&& r);
  /// Copies elements from the range [first, last), to another range beginning at d_first, omitting the elements which satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove_copy)
  OutputIt remove_copy(InputIt first, InputIt last, OutputIt d_first, const T& value);
  /// Copies elements from the range [first, last), to another range beginning at d_first, omitting the elements which satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove_copy)
  ForwardIt2 remove_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, const T& value);
  /// Copies elements from the range [first, last), to another range beginning at d_first, omitting the elements which satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove_copy)
  OutputIt remove_copy_if(InputIt first, InputIt last, OutputIt d_first, UnaryPred p);
  /// Copies elements from the range [first, last), to another range beginning at d_first, omitting the elements which satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove_copy)
  ForwardIt2 remove_copy_if(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, UnaryPred p);
  /// Removes all elements satisfying specific criteria from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove)
  ForwardIt remove_if(ForwardIt first, ForwardIt last, UnaryPred p);
  /// Removes all elements satisfying specific criteria from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/remove)
  ForwardIt remove_if(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p);
  /// Replaces all elements in the range [first, last) with new_value if they satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace)
  void replace(ForwardIt first, ForwardIt last, const T& old_value, const T& new_value);
  /// Replaces all elements in the range [first, last) with new_value if they satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace)
  void replace(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, const T& old_value, const T& new_value);
  /// Copies the elements from the range [first, last) to another range beginning at d_first, while replacing all elements satisfying specific criteria with new_value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace_copy)
  OutputIt replace_copy(InputIt first, InputIt last, OutputIt d_first, const T& old_value, const T& new_value);
  /// Copies the elements from the range [first, last) to another range beginning at d_first, while replacing all elements satisfying specific criteria with new_value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace_copy)
  ForwardIt2 replace_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, const T& old_value, const T& new_value);
  /// Copies the elements from the range [first, last) to another range beginning at d_first, while replacing all elements satisfying specific criteria with new_value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace_copy)
  OutputIt replace_copy_if(InputIt first, InputIt last, OutputIt d_first, UnaryPred p, const T& new_value);
  /// Copies the elements from the range [first, last) to another range beginning at d_first, while replacing all elements satisfying specific criteria with new_value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace_copy)
  ForwardIt2 replace_copy_if(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, UnaryPred p, const T& new_value);
  /// Replaces all elements in the range [first, last) with new_value if they satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace)
  void replace_if(ForwardIt first, ForwardIt last, UnaryPred p, const T& new_value);
  /// Replaces all elements in the range [first, last) with new_value if they satisfy specific criteria.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/replace)
  void replace_if(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, UnaryPred p, const T& new_value);
  /// Reverses the order of the elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reverse)
  void reverse(BidirIt first, BidirIt last);
  /// Reverses the order of the elements in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reverse)
  void reverse(ExecutionPolicy&& policy, BidirIt first, BidirIt last);
  /// Given \(\scriptsize N\)N as std::distance(first, last). Copies the elements from the range [first, last) (source range) to another range of \(\scriptsize N\)N elements beginning at d_first (destination range) in such a way that the elements in the destination range are in reverse order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reverse_copy)
  OutputIt reverse_copy(BidirIt first, BidirIt last, OutputIt d_first);
  /// Given \(\scriptsize N\)N as std::distance(first, last). Copies the elements from the range [first, last) (source range) to another range of \(\scriptsize N\)N elements beginning at d_first (destination range) in such a way that the elements in the destination range are in reverse order.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/reverse_copy)
  ForwardIt reverse_copy(ExecutionPolicy&& policy, BidirIt first, BidirIt last, ForwardIt d_first);
  /// Performs a left rotation on a range of elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/rotate)
  ForwardIt rotate(ForwardIt first, ForwardIt middle, ForwardIt last);
  /// Performs a left rotation on a range of elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/rotate)
  ForwardIt rotate(ExecutionPolicy&& policy, ForwardIt first, ForwardIt middle, ForwardIt last);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way, that the element *(n_first) becomes the first element of the new range and *(n_first - 1) becomes the last element.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/rotate_copy)
  OutputIt rotate_copy(ForwardIt first, ForwardIt n_first, ForwardIt last, OutputIt d_first);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way, that the element *(n_first) becomes the first element of the new range and *(n_first - 1) becomes the last element.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/rotate_copy)
  ForwardIt2 rotate_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 n_first, ForwardIt1 last, ForwardIt2 d_first);
  /// Selects n elements from the sequence [first, last) (without replacement) such that each possible sample has equal probability of appearance, and writes those selected elements into the output iterator out. Random numbers are generated using the random number generator g.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sample)
  SampleIterator sample(PopulationIt first, PopulationIt last, SampleIt out, Distance n, URBG&& g);
  /// 1-4) Searches for the first occurrence of the sequence of elements [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search)
  ForwardIt1 search(ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last);
  /// 1-4) Searches for the first occurrence of the sequence of elements [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search)
  ForwardIt1 search(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last);
  /// 1-4) Searches for the first occurrence of the sequence of elements [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search)
  ForwardIt1 search(ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last, BinaryPred p);
  /// 1-4) Searches for the first occurrence of the sequence of elements [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search)
  ForwardIt1 search(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 s_first, ForwardIt2 s_last, BinaryPred p);
  /// 1-4) Searches for the first occurrence of the sequence of elements [s_first, s_last) in the range [first, last).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search)
  ForwardIt search(ForwardIt first, ForwardIt last, const Searcher& searcher);
  /// Searches the range [first, last) for the first sequence of count identical elements, each equal to the given value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search_n)
  ForwardIt search_n(ForwardIt first, ForwardIt last, Size count, const T& value);
  /// Searches the range [first, last) for the first sequence of count identical elements, each equal to the given value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search_n)
  ForwardIt search_n(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Size count, const T& value);
  /// Searches the range [first, last) for the first sequence of count identical elements, each equal to the given value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search_n)
  ForwardIt search_n(ForwardIt first, ForwardIt last, Size count, const T& value, BinaryPred p);
  /// Searches the range [first, last) for the first sequence of count identical elements, each equal to the given value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/search_n)
  ForwardIt search_n(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, Size count, const T& value, BinaryPred p);
  /// Copies the elements from the sorted range [first1, last1) which are not found in the sorted range [first2, last2) to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_difference)
  OutputIt set_difference(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first);
  /// Copies the elements from the sorted range [first1, last1) which are not found in the sorted range [first2, last2) to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_difference)
  ForwardIt3 set_difference(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first);
  /// Copies the elements from the sorted range [first1, last1) which are not found in the sorted range [first2, last2) to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_difference)
  OutputIt set_difference(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first, Compare comp);
  /// Copies the elements from the sorted range [first1, last1) which are not found in the sorted range [first2, last2) to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_difference)
  ForwardIt3 set_difference(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first, Compare comp);
  /// Constructs a sorted range beginning at d_first consisting of elements that are found in both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_intersection)
  OutputIt set_intersection(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first);
  /// Constructs a sorted range beginning at d_first consisting of elements that are found in both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_intersection)
  ForwardIt3 set_intersection(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first);
  /// Constructs a sorted range beginning at d_first consisting of elements that are found in both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_intersection)
  OutputIt set_intersection(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first, Compare comp);
  /// Constructs a sorted range beginning at d_first consisting of elements that are found in both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_intersection)
  ForwardIt3 set_intersection(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first, Compare comp);
  /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_symmetric_difference)
  OutputIt set_symmetric_difference(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first);
  /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_symmetric_difference)
  ForwardIt3 set_symmetric_difference(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first);
  /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_symmetric_difference)
  OutputIt set_symmetric_difference(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first, Compare comp);
  /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at d_first. The output range is also sorted.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_symmetric_difference)
  ForwardIt3 set_symmetric_difference(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first, Compare comp);
  /// Constructs a sorted union beginning at d_first consisting of the set of elements present in one or both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_union)
  OutputIt set_union(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first);
  /// Constructs a sorted union beginning at d_first consisting of the set of elements present in one or both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_union)
  ForwardIt3 set_union(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first);
  /// Constructs a sorted union beginning at d_first consisting of the set of elements present in one or both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_union)
  OutputIt set_union(InputIt1 first1, InputIt1 last1, InputIt2 first2, InputIt2 last2, OutputIt d_first, Compare comp);
  /// Constructs a sorted union beginning at d_first consisting of the set of elements present in one or both sorted ranges [first1, last1) and [first2, last2).
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/set_union)
  ForwardIt3 set_union(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt2 last2, ForwardIt3 d_first, Compare comp);
  /// Shifts the elements in the range [first, last) by n positions.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/shift)
  ForwardIt shift_left(ForwardIt first, ForwardIt last, typename std::iterator_traits<ForwardIt>:: difference_type n);
  /// Shifts the elements in the range [first, last) by n positions.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/shift)
  ForwardIt shift_left(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, typename std::iterator_traits<ForwardIt>:: difference_type n);
  /// Shifts the elements in the range [first, last) by n positions.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/shift)
  ForwardIt shift_right(ForwardIt first, ForwardIt last, typename std::iterator_traits<ForwardIt>:: difference_type n);
  /// Shifts the elements in the range [first, last) by n positions.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/shift)
  ForwardIt shift_right(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, typename std::iterator_traits<ForwardIt>:: difference_type n);
  /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/random_shuffle)
  void shuffle(RandomIt first, RandomIt last, URBG&& g);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equal elements is not guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort)
  void sort(RandomIt first, RandomIt last);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equal elements is not guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort)
  void sort(ExecutionPolicy&& policy, RandomIt first, RandomIt last);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equal elements is not guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort)
  void sort(RandomIt first, RandomIt last, Compare comp);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equal elements is not guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort)
  void sort(ExecutionPolicy&& policy, RandomIt first, RandomIt last, Compare comp);
  /// Converts the heap [first, last) into a sorted range. The heap property is no longer maintained.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort_heap)
  void sort_heap(RandomIt first, RandomIt last);
  /// Converts the heap [first, last) into a sorted range. The heap property is no longer maintained.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/sort_heap)
  void sort_heap(RandomIt first, RandomIt last, Compare comp);
  /// Reorders the elements in the range [first, last) in such a way that all elements for which the predicate p returns true precede the elements for which predicate p returns false. Relative order of the elements is preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_partition)
  BidirIt stable_partition(BidirIt first, BidirIt last, UnaryPred p);
  /// Reorders the elements in the range [first, last) in such a way that all elements for which the predicate p returns true precede the elements for which predicate p returns false. Relative order of the elements is preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_partition)
  BidirIt stable_partition(ExecutionPolicy&& policy, BidirIt first, BidirIt last, UnaryPred p);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_sort)
  void stable_sort(RandomIt first, RandomIt last);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_sort)
  void stable_sort(ExecutionPolicy&& policy, RandomIt first, RandomIt last);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_sort)
  void stable_sort(RandomIt first, RandomIt last, Compare comp);
  /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is guaranteed to be preserved.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/stable_sort)
  void stable_sort(ExecutionPolicy&& policy, RandomIt first, RandomIt last, Compare comp);
  /// Exchanges elements between range [first1, last1) and another range of std::distance(first1, last1) elements starting at first2.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/swap_ranges)
  ForwardIt2 swap_ranges(ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2);
  /// Exchanges elements between range [first1, last1) and another range of std::distance(first1, last1) elements starting at first2.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/swap_ranges)
  ForwardIt2 swap_ranges(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2);
  /// std::transform applies the given function to the elements of the given input range(s), and stores the result in an output range starting from d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform)
  OutputIt transform(InputIt first1, InputIt last1, OutputIt d_first, UnaryOp unary_op);
  /// std::transform applies the given function to the elements of the given input range(s), and stores the result in an output range starting from d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform)
  ForwardIt2 transform(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 d_first, UnaryOp unary_op);
  /// std::transform applies the given function to the elements of the given input range(s), and stores the result in an output range starting from d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform)
  OutputIt transform(InputIt1 first1, InputIt1 last1, InputIt2 first2, OutputIt d_first, BinaryOp binary_op);
  /// std::transform applies the given function to the elements of the given input range(s), and stores the result in an output range starting from d_first.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/transform)
  ForwardIt3 transform(ExecutionPolicy&& policy, ForwardIt1 first1, ForwardIt1 last1, ForwardIt2 first2, ForwardIt3 d_first, BinaryOp binary_op);
  /// Removes all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique)
  ForwardIt unique(ForwardIt first, ForwardIt last);
  /// Removes all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique)
  ForwardIt unique(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// Removes all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique)
  ForwardIt unique(ForwardIt first, ForwardIt last, BinaryPred p);
  /// Removes all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a past-the-end iterator for the new end of the range.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique)
  ForwardIt unique(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, BinaryPred p);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way that there are no consecutive equal elements. Only the first element of each group of equal elements is copied.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique_copy)
  OutputIt unique_copy(InputIt first, InputIt last, OutputIt d_first);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way that there are no consecutive equal elements. Only the first element of each group of equal elements is copied.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique_copy)
  ForwardIt2 unique_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way that there are no consecutive equal elements. Only the first element of each group of equal elements is copied.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique_copy)
  OutputIt unique_copy(InputIt first, InputIt last, OutputIt d_first, BinaryPred p);
  /// Copies the elements from the range [first, last), to another range beginning at d_first in such a way that there are no consecutive equal elements. Only the first element of each group of equal elements is copied.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/unique_copy)
  ForwardIt2 unique_copy(ExecutionPolicy&& policy, ForwardIt1 first, ForwardIt1 last, ForwardIt2 d_first, BinaryPred p);
  /// Searches for the first element in the partitioned range [first, last) which is ordered after value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/upper_bound)
  ForwardIt upper_bound(ForwardIt first, ForwardIt last, const T& value);
  /// Searches for the first element in the partitioned range [first, last) which is ordered after value.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/upper_bound)
  ForwardIt upper_bound(ForwardIt first, ForwardIt last, const T& value, Compare comp);
}
/// Qualify names in `std::ranges` after including `<algorithm>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<algorithm>`.
  namespace ranges {
    /// Searches the range [first, last) for the first two consecutive equal elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/adjacent_find)
    I adjacent_find(I first, S last, Pred pred = {}, Proj proj = {});
    /// Searches the range [first, last) for the first two consecutive equal elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/adjacent_find)
    ranges::borrowed_iterator_t<R> adjacent_find(R&& r, Pred pred = {}, Proj proj = {});
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool all_of(I first, S last, Pred pred, Proj proj = {});
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool all_of(R&& r, Pred pred, Proj proj = {});
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool any_of(I first, S last, Pred pred, Proj proj = {});
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool any_of(R&& r, Pred pred, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::binary_transform_result`.
    class binary_transform_result;
    /// If the value of v is within [lo, hi], returns v; otherwise returns the nearest boundary.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/clamp)
    const T& clamp(const T& v, const T& lo, const T& hi, Comp comp = {}, Proj proj = {});
    /// Search-based algorithm that checks whether or not a given range contains a value with iterator-sentinel pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/contains)
    requires std::indirect_binary_predicate<ranges::equal_to, std::projected<I, Proj>, const T*> constexpr bool contains(I first, S last, const T& value, Proj proj = {});
    /// Search-based algorithm that checks whether or not a given range contains a value with iterator-sentinel pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/contains)
    requires std::indirect_binary_predicate<ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr bool contains(R&& r, const T& value, Proj proj = {});
    /// Search-based algorithm that checks whether or not a given range contains a value with iterator-sentinel pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/contains)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr bool contains_subrange(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Search-based algorithm that checks whether or not a given range contains a value with iterator-sentinel pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/contains)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr bool contains_subrange(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Copies the elements in the range, defined by [first, last), to another range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy)
    requires std::indirectly_copyable<I, O> constexpr copy_result<I, O> copy(I first, S last, O result);
    /// Copies the elements in the range, defined by [first, last), to another range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr copy_result<ranges::borrowed_iterator_t<R>, O> copy(R&& r, O result);
    /// Copies the elements from the range, defined by [first, last), to another range [result - N, result), where N = ranges::distance(first, last). 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy_backward)
    requires std::indirectly_copyable<I1, I2> constexpr copy_backward_result<I1, I2> copy_backward(I1 first, S1 last, I2 result);
    /// Copies the elements from the range, defined by [first, last), to another range [result - N, result), where N = ranges::distance(first, last). 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy_backward)
    requires std::indirectly_copyable<ranges::iterator_t<R>, I> constexpr copy_backward_result<ranges::borrowed_iterator_t<R>, I> copy_backward(R&& r, I result);
    /// Include `<algorithm>` to use `std::ranges::copy_backward_result`.
    class copy_backward_result;
    /// Copies the elements in the range, defined by [first, last), to another range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy)
    requires std::indirectly_copyable<I, O> constexpr copy_if_result<I, O> copy_if(I first, S last, O result, Pred pred, Proj proj = {});
    /// Copies the elements in the range, defined by [first, last), to another range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr copy_if_result<ranges::borrowed_iterator_t<R>, O> copy_if(R&& r, O result, Pred pred, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::copy_if_result`.
    class copy_if_result;
    /// Copies exactly n values from the range beginning at first to the range beginning at result by performing *(result + i) = *(first + i) for each integer in [​0​, n). The behavior is undefined if result is within the range [first, first + n) (ranges::copy_backward might be used instead in this case).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/copy_n)
    requires std::indirectly_copyable<I, O> constexpr copy_n_result<I, O> copy_n(I first, std::iter_difference_t<I> n, O result);
    /// Include `<algorithm>` to use `std::ranges::copy_n_result`.
    class copy_n_result;
    /// Include `<algorithm>` to use `std::ranges::copy_result`.
    class copy_result;
    /// Returns the number of elements in the range [first, last) satisfying specific criteria.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/count)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T*> constexpr std::iter_difference_t<I> count(I first, S last, const T& value, Proj proj = {});
    /// Returns the number of elements in the range [first, last) satisfying specific criteria.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/count)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr ranges::range_difference_t<R> count(R&& r, const T& value, Proj proj = {});
    /// Returns the number of elements in the range [first, last) satisfying specific criteria.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/count)
    std::iter_difference_t<I> count_if(I first, S last, Pred pred, Proj proj = {});
    /// Returns the number of elements in the range [first, last) satisfying specific criteria.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/count)
    ranges::range_difference_t<R> count_if(R&& r, Pred pred, Proj proj = {});
    /// Checks whether the second range matches the suffix of the first range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/ends_with)
    auto ends_with(...);
    /// Returns true if the projected values of the range [first1, last1) are equal to the projected values of the range [first2, last2), and false otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/equal)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr bool equal(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Returns true if the projected values of the range [first1, last1) are equal to the projected values of the range [first2, last2), and false otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/equal)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr bool equal(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Assigns the given value to the elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fill)
    O fill(O first, S last, const T& value);
    /// Assigns the given value to the elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fill)
    ranges::borrowed_iterator_t<R> fill(R&& r, const T& value);
    /// Assigns the given value to all elements in the range [first, first + n).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fill_n)
    O fill_n(O first, std::iter_difference_t<O> n, const T& value);
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T*> constexpr I find(I first, S last, const T& value, Proj proj = {});
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr ranges::borrowed_iterator_t<R> find(R&& r, const T& value, Proj proj = {});
    /// Searches for the last occurrence of the sequence [first2, last2) in the range [first1, last1), after projection with proj1 and proj2 respectively. The projected elements are compared using the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_end)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr ranges::subrange<I1> find_end(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Searches for the last occurrence of the sequence [first2, last2) in the range [first1, last1), after projection with proj1 and proj2 respectively. The projected elements are compared using the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_end)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr ranges::borrowed_subrange_t<R1> find_end(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Searches the range [first1, last1) for any of the elements in the range [first2, last2), after projecting the ranges with proj1 and proj2 respectively. The projected elements are compared using the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_first_of)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr I1 find_first_of(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Searches the range [first1, last1) for any of the elements in the range [first2, last2), after projecting the ranges with proj1 and proj2 respectively. The projected elements are compared using the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_first_of)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr ranges::borrowed_iterator_t<R1> find_first_of(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    I find_if(I first, S last, Pred pred, Proj proj = {});
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    ranges::borrowed_iterator_t<R> find_if(R&& r, Pred pred, Proj proj = {});
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    I find_if_not(I first, S last, Pred pred, Proj proj = {});
    /// Returns the first element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find)
    ranges::borrowed_iterator_t<R> find_if_not(R&& r, Pred pred, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T*> constexpr ranges::subrange<I> find_last(I first, S last, const T& value, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr ranges::borrowed_subrange_t<R> find_last(R&& r, const T& value, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    ranges::subrange<I> find_last_if(I first, S last, Pred pred, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    ranges::borrowed_subrange_t<R> find_last_if(R&& r, Pred pred, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    ranges::subrange<I> find_last_if_not(I first, S last, Pred pred, Proj proj = {});
    /// Returns the last element in the range [first, last) that satisfies specific criteria:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/find_last)
    ranges::borrowed_subrange_t<R> find_last_if_not(R&& r, Pred pred, Proj proj = {});
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(init, x1), x2), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left)
    auto fold_left(I first, S last, T init, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(init, x1), x2), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left)
    auto fold_left(R&& r, T init, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(x1, x2), x3), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_first)
    requires std::constructible_from<std::iter_value_t<I>, std::iter_reference_t<I>> constexpr auto fold_left_first(I first, S last, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(x1, x2), x3), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_first)
    requires std::constructible_from< ranges::range_value_t<R>, ranges::range_reference_t<R>> constexpr auto fold_left_first(R&& r, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(x1, x2), x3), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_first_with_iter)
    requires std::constructible_from< std::iter_value_t<I>, std::iter_reference_t<I>> constexpr /* see description */ fold_left_first_with_iter(I first, S last, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(x1, x2), x3), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_first_with_iter)
    requires std::constructible_from< ranges::range_value_t<R>, ranges::range_reference_t<R>> constexpr /* see description */ fold_left_first_with_iter(R&& r, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(init, x1), x2), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_with_iter)
    /* see description */ fold_left_with_iter(I first, S last, T init, F f);
    /// Left-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(f(f(f(init, x1), x2), ...), xn), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_left_with_iter)
    /* see description */ fold_left_with_iter(R&& r, T init, F f);
    /// Right-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(x1, f(x2, ...f(xn, init))), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_right)
    auto fold_right(I first, S last, T init, F f);
    /// Right-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(x1, f(x2, ...f(xn, init))), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_right)
    auto fold_right(R&& r, T init, F f);
    /// Right-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(x1, f(x2, ...f(xn-1, xn))), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_right_last)
    requires std::constructible_from< std::iter_value_t<I>, std::iter_reference_t<I>> constexpr auto fold_right_last(I first, S last, F f);
    /// Right-folds the elements of given range, that is, returns the result of evaluation of the chain expression:f(x1, f(x2, ...f(xn-1, xn))), where x1, x2, ..., xn are elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/fold_right_last)
    requires std::constructible_from< ranges::range_value_t<R>, ranges::range_reference_t<R>> constexpr auto fold_right_last(R&& r, F f);
    /// Applies the given function object f to the result of the value projected by each iterator in the range [first, last), in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/for_each)
    for_each_result<I, Fun> for_each(I first, S last, Fun f, Proj proj = {});
    /// Applies the given function object f to the result of the value projected by each iterator in the range [first, last), in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/for_each)
    for_each_result<ranges::borrowed_iterator_t<R>, Fun> for_each(R&& r, Fun f, Proj proj = {});
    /// Applies the given function object f to the projected result by proj of dereferencing each iterator in the range [first, first + n), in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/for_each_n)
    for_each_n_result<I, Fun> for_each_n(I first, std::iter_difference_t<I> n, Fun f, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::for_each_n_result`.
    class for_each_n_result;
    /// Include `<algorithm>` to use `std::ranges::for_each_result`.
    class for_each_result;
    /// Assigns the result of successive invocations of the function object gen to each element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/generate)
    requires std::invocable<F&> && std::indirectly_writable<O, std::invoke_result_t<F&>> constexpr O generate(O first, S last, F gen);
    /// Assigns the result of successive invocations of the function object gen to each element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/generate)
    requires std::invocable<F&> && ranges::output_range<R, std::invoke_result_t<F&>> constexpr ranges::borrowed_iterator_t<R> generate(R&& r, F gen);
    /// Assigns the result of successive invocations of the function object gen to each element in the range [first, first + n), if 0 < n. Does nothing otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/generate_n)
    requires std::invocable<F&> && std::indirectly_writable<O, std::invoke_result_t<F&>> constexpr O generate_n(O first, std::iter_difference_t<O> n, F gen);
    /// ranges::in_found_result is a class template that provides a way to store an iterator and a boolean flag as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_found_result)
    class in_found_result;
    /// ranges::in_fun_result is a class template that provides a way to store an iterator and a function object as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_fun_result)
    auto in_fun_result(...);
    /// ranges::in_in_out_result is a class template that provides a way to store three iterators as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_in_out_result)
    class in_in_out_result;
    /// ranges::in_in_result is a class template that provides a way to store two iterators as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_in_result)
    class in_in_result;
    /// ranges::in_out_out_result is a class template that provides a way to store three iterators as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_out_out_result)
    class in_out_out_result;
    /// ranges::in_out_result is a class template that provides a way to store two iterators as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_out_result)
    class in_out_result;
    /// ranges::in_value_result is a class template that provides a way to store an iterator and a value as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/in_value_result)
    class in_value_result;
    /// Returns true if the projections of the sorted range [first2, last2) is a subsequence of the projections of the sorted range [first1, last1).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/includes)
    bool includes(I1 first1, S1 last1, I2 first2, S2 last2, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Returns true if the projections of the sorted range [first2, last2) is a subsequence of the projections of the sorted range [first1, last1).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/includes)
    bool includes(R1&& r1, R2&& r2, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/inplace_merge)
    requires std::sortable<I, Comp, Proj> I inplace_merge(I first, I middle, S last, Comp comp = {}, Proj proj = {});
    /// Merges two consecutive sorted ranges [first, middle) and [middle, last) into one sorted range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/inplace_merge)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> ranges::borrowed_iterator_t<R> inplace_merge(R&& r, ranges::iterator_t<R> middle, Comp comp = {}, Proj proj = {});
    /// Checks whether the specified range represents a heap with respect to comp and proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_heap)
    bool is_heap(I first, S last, Comp comp = {}, Proj proj = {});
    /// Checks whether the specified range represents a heap with respect to comp and proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_heap)
    bool is_heap(R&& r, Comp comp = {}, Proj proj = {});
    /// Within the specified range, finds the longest range which starting from the beginning of the specified range and represents a heap with respect to comp and proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_heap_until)
    I is_heap_until(I first, S last, Comp comp = {}, Proj proj = {});
    /// Within the specified range, finds the longest range which starting from the beginning of the specified range and represents a heap with respect to comp and proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_heap_until)
    ranges::borrowed_iterator_t<R> is_heap_until(R&& r, Comp comp = {}, Proj proj = {});
    /// Returns true if all elements in the range [first, last) that satisfy the predicate pred after projection appear before all elements that don't. Also returns true if [first, last) is empty.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_partitioned)
    bool is_partitioned(I first, S last, Pred pred, Proj proj = {});
    /// Returns true if all elements in the range [first, last) that satisfy the predicate pred after projection appear before all elements that don't. Also returns true if [first, last) is empty.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_partitioned)
    bool is_partitioned(R&& r, Pred pred, Proj proj = {});
    /// Returns true if there exists a permutation of the elements in range [first1, last1) that makes the range equal to [first2, last2) (after application of corresponding projections Proj1, Proj2, and using the binary predicate Pred as a comparator). Otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_permutation)
    bool is_permutation(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Returns true if there exists a permutation of the elements in range [first1, last1) that makes the range equal to [first2, last2) (after application of corresponding projections Proj1, Proj2, and using the binary predicate Pred as a comparator). Otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_permutation)
    bool is_permutation(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Checks if the elements in range [first, last) are sorted in non-descending order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_sorted)
    bool is_sorted(I first, S last, Comp comp = {}, Proj proj = {});
    /// Checks if the elements in range [first, last) are sorted in non-descending order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_sorted)
    bool is_sorted(R&& r, Comp comp = {}, Proj proj = {});
    /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_sorted_until)
    I is_sorted_until(I first, S last, Comp comp = {}, Proj proj = {});
    /// Examines the range [first, last) and finds the largest range beginning at first in which the elements are sorted in non-descending order.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/is_sorted_until)
    ranges::borrowed_iterator_t<R> is_sorted_until(R&& r, Comp comp = {}, Proj proj = {});
    /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/lexicographical_compare)
    bool lexicographical_compare(I1 first1, S1 last1, I2 first2, S2 last2, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Checks if the first range [first1, last1) is lexicographically less than the second range [first2, last2).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/lexicographical_compare)
    bool lexicographical_compare(R1&& r1, R2&& r2, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Constructs a heap with respect to comp and proj from the elements in the specified range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/make_heap)
    requires std::sortable<I, Comp, Proj> constexpr I make_heap(I first, S last, Comp comp = {}, Proj proj = {});
    /// Constructs a heap with respect to comp and proj from the elements in the specified range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/make_heap)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> make_heap(R&& r, Comp comp = {}, Proj proj = {});
    /// Returns the greater of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/max)
    const T& max(const T& a, const T& b, Comp comp = {}, Proj proj = {});
    /// Returns the greater of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/max)
    T max(std::initializer_list<T> r, Comp comp = {}, Proj proj = {});
    /// Returns the greater of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/max)
    requires std::indirectly_copyable_storable<ranges::iterator_t<R>, ranges::range_value_t<R>*> constexpr ranges::range_value_t<R> max(R&& r, Comp comp = {}, Proj proj = {});
    /// Finds the greatest element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/max_element)
    I max_element(I first, S last, Comp comp = {}, Proj proj = {});
    /// Finds the greatest element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/max_element)
    ranges::borrowed_iterator_t<R> max_element(R&& r, Comp comp = {}, Proj proj = {});
    /// Merges two sorted ranges [[first1, last1) and [first2, last2) into one sorted range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/merge)
    requires std::mergeable<I1, I2, O, Comp, Proj1, Proj2> constexpr merge_result<I1, I2, O> merge(I1 first1, S1 last1, I2 first2, S2 last2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Merges two sorted ranges [[first1, last1) and [first2, last2) into one sorted range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/merge)
    requires std::mergeable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, O, Comp, Proj1, Proj2> constexpr merge_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>, O> merge(R1&& r1, R2&& r2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::merge_result`.
    class merge_result;
    /// Returns the smaller of the given projected elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/min)
    const T& min(const T& a, const T& b, Comp comp = {}, Proj proj = {});
    /// Returns the smaller of the given projected elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/min)
    T min(std::initializer_list<T> r, Comp comp = {}, Proj proj = {});
    /// Returns the smaller of the given projected elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/min)
    requires std::indirectly_copyable_storable<ranges::iterator_t<R>, ranges::range_value_t<R>*> constexpr ranges::range_value_t<R> min(R&& r, Comp comp = {}, Proj proj = {});
    /// Finds the smallest element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/min_element)
    I min_element(I first, S last, Comp comp = {}, Proj proj = {});
    /// Finds the smallest element in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/min_element)
    ranges::borrowed_iterator_t<R> min_element(R&& r, Comp comp = {}, Proj proj = {});
    /// ranges::min_max_result is a class template that provides a way to store two objects or references of the same type as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/min_max_result)
    class min_max_result;
    /// Returns the smallest and the greatest of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/minmax)
    ranges::minmax_result<const T&> minmax(const T& a, const T& b, Comp comp = {}, Proj proj = {});
    /// Returns the smallest and the greatest of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/minmax)
    ranges::minmax_result<T> minmax(std::initializer_list<T> r, Comp comp = {}, Proj proj = {});
    /// Returns the smallest and the greatest of the given projected values.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/minmax)
    requires std::indirectly_copyable_storable<ranges::iterator_t<R>, ranges::range_value_t<R>*> constexpr ranges::minmax_result<ranges::range_value_t<R>> minmax(R&& r, Comp comp = {}, Proj proj = {});
    /// Finds the smallest and largest elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/minmax_element)
    minmax_element_result<I> minmax_element(I first, S last, Comp comp = {}, Proj proj = {});
    /// Finds the smallest and largest elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/minmax_element)
    minmax_element_result<ranges::borrowed_iterator_t<R>> minmax_element(R&& r, Comp comp = {}, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::minmax_element_result`.
    class minmax_element_result;
    /// Include `<algorithm>` to use `std::ranges::minmax_result`.
    class minmax_result;
    /// Returns the first mismatching pair of projected elements from two ranges: one defined by [first1, last1) or r1 and another defined by [first2, last2) or r2.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/mismatch)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr mismatch_result<I1, I2> mismatch(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Returns the first mismatching pair of projected elements from two ranges: one defined by [first1, last1) or r1 and another defined by [first2, last2) or r2.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/mismatch)
    requires std::indirectly_comparable< ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr mismatch_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>> mismatch(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::mismatch_result`.
    class mismatch_result;
    /// Moves the elements in the range, defined by [first, last), to another range beginning at result. The behavior is undefined if result is within the range [first, last). In such a case, ranges::move_backward may be used instead.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/move)
    requires std::indirectly_movable<I, O> constexpr move_result<I, O> move(I first, S last, O result);
    /// Moves the elements in the range, defined by [first, last), to another range beginning at result. The behavior is undefined if result is within the range [first, last). In such a case, ranges::move_backward may be used instead.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/move)
    requires std::indirectly_movable<ranges::iterator_t<R>, O> constexpr move_result<ranges::borrowed_iterator_t<R>, O> move(R&& r, O result);
    /// Moves the elements in the range, defined by [first, last), to another range [result - N, result), where N = ranges::distance(first, last). 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/move_backward)
    requires std::indirectly_movable<I1, I2> constexpr move_backward_result<I1, I2> move_backward(I1 first, S1 last, I2 result);
    /// Moves the elements in the range, defined by [first, last), to another range [result - N, result), where N = ranges::distance(first, last). 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/move_backward)
    requires std::indirectly_movable<ranges::iterator_t<R>, I> constexpr move_backward_result<ranges::borrowed_iterator_t<R>, I> move_backward(R&& r, I result);
    /// Include `<algorithm>` to use `std::ranges::move_backward_result`.
    class move_backward_result;
    /// Include `<algorithm>` to use `std::ranges::move_result`.
    class move_result;
    /// Transforms the range [first, last) into the next permutation, where the set of all permutations is ordered lexicographically with respect to binary comparison function object comp and projection function object proj. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/next_permutation)
    requires std::sortable<I, Comp, Proj> constexpr next_permutation_result<I> next_permutation(I first, S last, Comp comp = {}, Proj proj = {});
    /// Transforms the range [first, last) into the next permutation, where the set of all permutations is ordered lexicographically with respect to binary comparison function object comp and projection function object proj. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/next_permutation)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr next_permutation_result<ranges::borrowed_iterator_t<R>> next_permutation(R&& r, Comp comp = {}, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::next_permutation_result`.
    class next_permutation_result;
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool none_of(I first, S last, Pred pred, Proj proj = {});
    /// Checks if unary predicate pred returns false for at least one element in the range [first, last) (after projecting with the projection proj).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/all_any_none_of)
    bool none_of(R&& r, Pred pred, Proj proj = {});
    /// Reorders the elements in [first, last) such that:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/nth_element)
    requires std::sortable<I, Comp, Proj> constexpr I nth_element(I first, I nth, S last, Comp comp = {}, Proj proj = {});
    /// Reorders the elements in [first, last) such that:
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/nth_element)
    requires std::sortable<iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> nth_element(R&& r, iterator_t<R> nth, Comp comp = {}, Proj proj = {});
    /// ranges::out_value_result is a class template that provides a way to store an iterator and a value as a single unit.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/return_types/out_value_result)
    class out_value_result;
    /// Rearranges elements such that the range [first, middle) contains the sorted middle - first smallest elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partial_sort)
    requires std::sortable<I, Comp, Proj> constexpr I partial_sort(I first, I middle, S last, Comp comp = {}, Proj proj = {});
    /// Rearranges elements such that the range [first, middle) contains the sorted middle - first smallest elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partial_sort)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> partial_sort(R&& r, ranges::iterator_t<R> middle, Comp comp = {}, Proj proj = {});
    /// copies and partially sorts a range of elements(algorithm function object)
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partial_sort_copy)
    requires std::indirectly_copyable<I1, I2> && std::sortable<I2, Comp, Proj2> && std::indirect_strict_weak_order<Comp, std::projected<I1, Proj1>, std::projected<I2, Proj2>> constexpr partial_sort_copy_result<I1, I2> partial_sort_copy(I1 first, S1 last, I2 result_first, S2 result_last, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// copies and partially sorts a range of elements(algorithm function object)
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partial_sort_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R1>, ranges::iterator_t<R2>> && std::sortable<ranges::iterator_t<R2>, Comp, Proj2> && std::indirect_strict_weak_order<Comp, std::projected<ranges::iterator_t<R1>, Proj1>, std::projected<ranges::iterator_t<R2>, Proj2>> constexpr partial_sort_copy_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>> partial_sort_copy(R1&& r, R2&& result_r, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::partial_sort_copy_result`.
    class partial_sort_copy_result;
    /// Reorders the elements in the range [first, last) in such a way that the projection proj of all elements for which the predicate pred returns true precede the projection proj of elements for which predicate pred returns false. Relative order of elements is not preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition)
    ranges::subrange<I> partition(I first, S last, Pred pred, Proj proj = {});
    /// Reorders the elements in the range [first, last) in such a way that the projection proj of all elements for which the predicate pred returns true precede the projection proj of elements for which predicate pred returns false. Relative order of elements is not preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> partition(R&& r, Pred pred, Proj proj = {});
    /// Copies the elements from the input range [first, last) to two different output ranges depending on the value returned by the predicate pred. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition_copy)
    requires std::indirectly_copyable<I, O1> && std::indirectly_copyable<I, O2> constexpr partition_copy_result<I, O1, O2> partition_copy(I first, S last, O1 out_true, O2 out_false, Pred pred, Proj proj = {});
    /// Copies the elements from the input range [first, last) to two different output ranges depending on the value returned by the predicate pred. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O1> && std::indirectly_copyable<ranges::iterator_t<R>, O2> constexpr partition_copy_result<ranges::borrowed_iterator_t<R>, O1, O2> partition_copy(R&& r, O1 out_true, O2 out_false, Pred pred, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::partition_copy_result`.
    class partition_copy_result;
    /// Examines the partitioned (as if by ranges::partition) range [first, last) or r and locates the end of the first partition, that is, the projected element that does not satisfy pred or last if all projected elements satisfy pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition_point)
    I partition_point(I first, S last, Pred pred, Proj proj = {});
    /// Examines the partitioned (as if by ranges::partition) range [first, last) or r and locates the end of the first partition, that is, the projected element that does not satisfy pred or last if all projected elements satisfy pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/partition_point)
    ranges::borrowed_iterator_t<R> partition_point(R&& r, Pred pred, Proj proj = {});
    /// Swaps the first element and the last element of the specified heap with respect to comp and proj and makes the subrange excluding the first position into a heap with respect to comp and proj. This has the effect of removing the first element from the specified heap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/pop_heap)
    requires std::sortable<I, Comp, Proj> constexpr I pop_heap(I first, S last, Comp comp = {}, Proj proj = {});
    /// Swaps the first element and the last element of the specified heap with respect to comp and proj and makes the subrange excluding the first position into a heap with respect to comp and proj. This has the effect of removing the first element from the specified heap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/pop_heap)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> pop_heap(R&& r, Comp comp = {}, Proj proj = {});
    /// Transforms the range [first, last) into the previous permutation, where the set of all permutations is ordered lexicographically with respect to binary comparison function object comp and projection function object proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/prev_permutation)
    requires std::sortable<I, Comp, Proj> constexpr prev_permutation_result<I> prev_permutation(I first, S last, Comp comp = {}, Proj proj = {});
    /// Transforms the range [first, last) into the previous permutation, where the set of all permutations is ordered lexicographically with respect to binary comparison function object comp and projection function object proj.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/prev_permutation)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr prev_permutation_result<ranges::borrowed_iterator_t<R>> prev_permutation(R&& r, Comp comp = {}, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::prev_permutation_result`.
    class prev_permutation_result;
    /// Inserts the last element in the specified range into a heap with respect to comp and proj, where the heap consists of all elements in the range except the last. The heap after the insertion will be the entire range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/push_heap)
    requires std::sortable<I, Comp, Proj> constexpr I push_heap(I first, S last, Comp comp = {}, Proj proj = {});
    /// Inserts the last element in the specified range into a heap with respect to comp and proj, where the heap consists of all elements in the range except the last. The heap after the insertion will be the entire range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/push_heap)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> push_heap(R&& r, Comp comp = {}, Proj proj = {});
    /// Removes all elements satisfying specific criteria from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove)
    requires std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T*> constexpr ranges::subrange<I> remove(I first, S last, const T& value, Proj proj = {});
    /// Removes all elements satisfying specific criteria from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove)
    requires std::permutable<ranges::iterator_t<R>> && std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr ranges::borrowed_subrange_t<R> remove(R&& r, const T& value, Proj proj = {});
    /// Copies elements from the source range [first, last), to the destination range beginning at result, omitting the elements which (after being projected by proj) satisfy specific criteria. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove_copy)
    requires std::indirectly_copyable<I, O> && std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T*> constexpr remove_copy_result<I, O> remove_copy(I first, S last, O result, const T& value, Proj proj = {});
    /// Copies elements from the source range [first, last), to the destination range beginning at result, omitting the elements which (after being projected by proj) satisfy specific criteria. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> && std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T*> constexpr remove_copy_result<ranges::borrowed_iterator_t<R>, O> remove_copy(R&& r, O result, const T& value, Proj proj = {});
    /// Copies elements from the source range [first, last), to the destination range beginning at result, omitting the elements which (after being projected by proj) satisfy specific criteria. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove_copy)
    requires std::indirectly_copyable<I, O> constexpr remove_copy_if_result<I, O> remove_copy_if(I first, S last, O result, Pred pred, Proj proj = {});
    /// Copies elements from the source range [first, last), to the destination range beginning at result, omitting the elements which (after being projected by proj) satisfy specific criteria. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr remove_copy_if_result<ranges::borrowed_iterator_t<R>, O> remove_copy_if(R&& r, O result, Pred pred, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::remove_copy_if_result`.
    class remove_copy_if_result;
    /// Include `<algorithm>` to use `std::ranges::remove_copy_result`.
    class remove_copy_result;
    /// Removes all elements satisfying specific criteria from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove)
    ranges::subrange<I> remove_if(I first, S last, Pred pred, Proj proj = {});
    /// Removes all elements satisfying specific criteria from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/remove)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> remove_if(R&& r, Pred pred, Proj proj = {});
    /// Replaces all elements satisfying specific criteria with new_value in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace)
    requires std::indirectly_writable<I, const T2&> && std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T1*> constexpr I replace(I first, S last, const T1& old_value, const T2& new_value, Proj proj = {});
    /// Replaces all elements satisfying specific criteria with new_value in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace)
    requires std::indirectly_writable<ranges::iterator_t<R>, const T2&> && std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T1*> constexpr ranges::borrowed_iterator_t<R> replace(R&& r, const T1& old_value, const T2& new_value, Proj proj = {});
    /// Copies the elements from the source range [first, last) to the destination range beginning at result, replacing all elements satisfying specific criteria with new_value. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace_copy)
    requires std::indirectly_copyable<I, O> && std::indirect_binary_predicate <ranges::equal_to, std::projected<I, Proj>, const T1*> constexpr replace_copy_result<I, O> replace_copy(I first, S last, O result, const T1& old_value, const T2& new_value, Proj proj = {});
    /// Copies the elements from the source range [first, last) to the destination range beginning at result, replacing all elements satisfying specific criteria with new_value. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> && std::indirect_binary_predicate <ranges::equal_to, std::projected<ranges::iterator_t<R>, Proj>, const T1*> constexpr replace_copy_result<ranges::borrowed_iterator_t<R>, O> replace_copy(R&& r, O result, const T1& old_value, const T2& new_value, Proj proj = {});
    /// Copies the elements from the source range [first, last) to the destination range beginning at result, replacing all elements satisfying specific criteria with new_value. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace_copy)
    requires std::indirectly_copyable<I, O> constexpr replace_copy_if_result<I, O> replace_copy_if(I first, S last, O result, Pred pred, const T& new_value, Proj proj = {});
    /// Copies the elements from the source range [first, last) to the destination range beginning at result, replacing all elements satisfying specific criteria with new_value. The behavior is undefined if the source and destination ranges overlap.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr replace_copy_if_result<ranges::borrowed_iterator_t<R>, O> replace_copy_if(R&& r, O result, Pred pred, const T& new_value, Proj proj = {});
    /// Include `<algorithm>` to use `std::ranges::replace_copy_if_result`.
    class replace_copy_if_result;
    /// Include `<algorithm>` to use `std::ranges::replace_copy_result`.
    class replace_copy_result;
    /// Replaces all elements satisfying specific criteria with new_value in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace)
    requires std::indirectly_writable<I, const T&> constexpr I replace_if(I first, S last, Pred pred, const T& new_value, Proj proj = {});
    /// Replaces all elements satisfying specific criteria with new_value in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/replace)
    requires std::indirectly_writable<ranges::iterator_t<R>, const T&> constexpr ranges::borrowed_iterator_t<R> replace_if(R&& r, Pred pred, const T& new_value, Proj proj = {});
    /// Reverses the order of the elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/reverse)
    requires std::permutable<I> constexpr I reverse(I first, S last);
    /// Reverses the order of the elements in the range [first, last).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/reverse)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_iterator_t<R> reverse(R&& r);
    /// Copies the elements from the source range [first, last) to the destination range [result, result + N), where N is ranges::distance(first, last), in such a way that the elements in the new range are in reverse order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/reverse_copy)
    requires std::indirectly_copyable<I, O> constexpr reverse_copy_result<I, O> reverse_copy(I first, S last, O result);
    /// Copies the elements from the source range [first, last) to the destination range [result, result + N), where N is ranges::distance(first, last), in such a way that the elements in the new range are in reverse order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/reverse_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr reverse_copy_result<ranges::borrowed_iterator_t<R>, O> reverse_copy(R&& r, O result);
    /// Include `<algorithm>` to use `std::ranges::reverse_copy_result`.
    class reverse_copy_result;
    /// Performs a left rotation on a range of elements. Specifically, ranges::rotate swaps the elements in the range [first, last) in such a way that the element *middle becomes the first element of the new range and *(middle - 1) becomes the last element.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/rotate)
    ranges::subrange<I> rotate(I first, I middle, S last);
    /// Performs a left rotation on a range of elements. Specifically, ranges::rotate swaps the elements in the range [first, last) in such a way that the element *middle becomes the first element of the new range and *(middle - 1) becomes the last element.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/rotate)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> rotate(R&& r, ranges::iterator_t<R> middle);
    /// Copies the elements from the source range [first, last), to the destination range beginning at result in such a way, that the element *middle becomes the first element of the destination range and *(middle - 1) becomes the last element. The result is that the destination range contains a left rotated copy of the source range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/rotate_copy)
    requires std::indirectly_copyable<I, O> constexpr rotate_copy_result<I, O> rotate_copy(I first, I middle, S last, O result);
    /// Copies the elements from the source range [first, last), to the destination range beginning at result in such a way, that the element *middle becomes the first element of the destination range and *(middle - 1) becomes the last element. The result is that the destination range contains a left rotated copy of the source range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/rotate_copy)
    requires std::indirectly_copyable<ranges::iterator_t<R>, O> constexpr rotate_copy_result<ranges::borrowed_iterator_t<R>, O> rotate_copy(R&& r, ranges::iterator_t<R> middle, O result);
    /// Include `<algorithm>` to use `std::ranges::rotate_copy_result`.
    class rotate_copy_result;
    /// Selects M = min(n, last - first) elements from the sequence [first, last) (without replacement) such that each possible sample has equal probability of appearance, and writes those selected elements into the range beginning at out.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/sample)
    auto sample(...);
    /// Searches for the first occurrence of the sequence of elements [first2, last2) in the range [first1, last1). Elements are compared using binary predicate pred after being projected with proj2 and proj1, respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/search)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr ranges::subrange<I1> search(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Searches for the first occurrence of the sequence of elements [first2, last2) in the range [first1, last1). Elements are compared using binary predicate pred after being projected with proj2 and proj1, respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/search)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr ranges::borrowed_subrange_t<R1> search(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Searches the range [first, last) for the first sequence of count elements whose projected values are each equal to the given value according to the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/search_n)
    requires std::indirectly_comparable<I, const T*, Pred, Proj> constexpr ranges::subrange<I> search_n(I first, S last, std::iter_difference_t<I> count, const T& value, Pred pred = {}, Proj proj = {});
    /// Searches the range [first, last) for the first sequence of count elements whose projected values are each equal to the given value according to the binary predicate pred.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/search_n)
    requires std::indirectly_comparable <ranges::iterator_t<R>, const T*, Pred, Proj> constexpr ranges::borrowed_subrange_t<R> search_n(R&& r, ranges::range_difference_t<R> count, const T& value, Pred pred = {}, Proj proj = {});
    /// Copies the elements from the sorted input range [first1, last1) which are not found in the sorted input range [first2, last2) to the output range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_difference)
    requires std::mergeable<I1, I2, O, Comp, Proj1, Proj2> constexpr set_difference_result<I1, O> set_difference(I1 first1, S1 last1, I2 first2, S2 last2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Copies the elements from the sorted input range [first1, last1) which are not found in the sorted input range [first2, last2) to the output range beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_difference)
    requires std::mergeable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, O, Comp, Proj1, Proj2> constexpr set_difference_result<ranges::borrowed_iterator_t<R1>, O> set_difference(R1&& r1, R2&& r2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::set_difference_result`.
    class set_difference_result;
    /// Constructs a sorted range beginning at result consisting of elements that are found in both sorted input ranges [first1, last1) and [first2, last2). If some element is found m times in [first1, last1) and n times in [first2, last2), the first min(m, n) elements will be copied from the first range to result. The order of equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_intersection)
    requires std::mergeable<I1, I2, O, Comp, Proj1, Proj2> constexpr set_intersection_result<I1, I2, O> set_intersection(I1 first1, S1 last1, I2 first2, S2 last2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Constructs a sorted range beginning at result consisting of elements that are found in both sorted input ranges [first1, last1) and [first2, last2). If some element is found m times in [first1, last1) and n times in [first2, last2), the first min(m, n) elements will be copied from the first range to result. The order of equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_intersection)
    requires std::mergeable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, O, Comp, Proj1, Proj2> constexpr set_intersection_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>, O> set_intersection(R1&& r1, R2&& r2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::set_intersection_result`.
    class set_intersection_result;
    /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at result. The resulting range is also sorted.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_symmetric_difference)
    requires std::mergeable<I1, I2, O, Comp, Proj1, Proj2> constexpr set_symmetric_difference_result<I1, I2, O> set_symmetric_difference(I1 first1, S1 last1, I2 first2, S2 last2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Computes symmetric difference of two sorted ranges: the elements that are found in either of the ranges, but not in both of them are copied to the range beginning at result. The resulting range is also sorted.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_symmetric_difference)
    requires std::mergeable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, O, Comp, Proj1, Proj2> constexpr set_symmetric_difference_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>, O> set_symmetric_difference(R1&& r1, R2&& r2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::set_symmetric_difference_result`.
    class set_symmetric_difference_result;
    /// Constructs a sorted union beginning at result consisting of the set of elements present in one or both sorted input ranges [first1, last1) and [first2, last2).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_union)
    requires std::mergeable<I1, I2, O, Comp, Proj1, Proj2> constexpr set_union_result<I1, I2, O> set_union(I1 first1, S1 last1, I2 first2, S2 last2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Constructs a sorted union beginning at result consisting of the set of elements present in one or both sorted input ranges [first1, last1) and [first2, last2).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/set_union)
    requires std::mergeable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, O, Comp, Proj1, Proj2> constexpr set_union_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>, O> set_union(R1&& r1, R2&& r2, O result, Comp comp = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::set_union_result`.
    class set_union_result;
    /// Shifts the elements in the range [first, last) or r by n positions. The behavior is undefined if [first, last) is not a valid range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shift)
    ranges::subrange<I> shift_left(I first, S last, std::iter_difference_t<I> n);
    /// Shifts the elements in the range [first, last) or r by n positions. The behavior is undefined if [first, last) is not a valid range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shift)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> shift_left(R&& r, ranges::range_difference_t<R> n);
    /// Shifts the elements in the range [first, last) or r by n positions. The behavior is undefined if [first, last) is not a valid range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shift)
    ranges::subrange<I> shift_right(I first, S last, std::iter_difference_t<I> n);
    /// Shifts the elements in the range [first, last) or r by n positions. The behavior is undefined if [first, last) is not a valid range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shift)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> shift_right(R&& r, ranges::range_difference_t<R> n);
    /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shuffle)
    requires std::permutable<I> && std::uniform_random_bit_generator<std::remove_reference_t<Gen>> I shuffle(I first, S last, Gen&& gen);
    /// Reorders the elements in the given range [first, last) such that each possible permutation of those elements has equal probability of appearance.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/shuffle)
    requires std::permutable<ranges::iterator_t<R>> && std::uniform_random_bit_generator<std::remove_reference_t<Gen>> ranges::borrowed_iterator_t<R> shuffle(R&& r, Gen&& gen);
    /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is not guaranteed to be preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/sort)
    requires std::sortable<I, Comp, Proj> constexpr I sort(I first, S last, Comp comp = {}, Proj proj = {});
    /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is not guaranteed to be preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/sort)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> sort(R&& r, Comp comp = {}, Proj proj = {});
    /// Sorts the elements in the specified range with respect to comp and proj, where the range originally represents a heap with respect to comp and proj. The sorted range no longer maintains the heap property.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/sort_heap)
    requires std::sortable<I, Comp, Proj> constexpr I sort_heap(I first, S last, Comp comp = {}, Proj proj = {});
    /// Sorts the elements in the specified range with respect to comp and proj, where the range originally represents a heap with respect to comp and proj. The sorted range no longer maintains the heap property.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/sort_heap)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> constexpr ranges::borrowed_iterator_t<R> sort_heap(R&& r, Comp comp = {}, Proj proj = {});
    /// Reorders the elements in the range [first, last) in such a way that the projection proj of all elements for which the predicate pred returns true precede the projection proj of elements for which predicate pred returns false. The algorithms is stable, i.e. the relative order of elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/stable_partition)
    requires std::permutable<I> ranges::subrange<I> stable_partition(I first, S last, Pred pred, Proj proj = {});
    /// Reorders the elements in the range [first, last) in such a way that the projection proj of all elements for which the predicate pred returns true precede the projection proj of elements for which predicate pred returns false. The algorithms is stable, i.e. the relative order of elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/stable_partition)
    requires std::permutable<ranges::iterator_t<R>> ranges::borrowed_subrange_t<R> stable_partition(R&& r, Pred pred, Proj proj = {});
    /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is stable, i.e. guaranteed to be preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/stable_sort)
    requires std::sortable<I, Comp, Proj> I stable_sort(I first, S last, Comp comp = {}, Proj proj = {});
    /// Sorts the elements in the range [first, last) in non-descending order. The order of equivalent elements is stable, i.e. guaranteed to be preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/stable_sort)
    requires std::sortable<ranges::iterator_t<R>, Comp, Proj> ranges::borrowed_iterator_t<R> stable_sort(R&& r, Comp comp = {}, Proj proj = {});
    /// Checks whether the second range matches the prefix of the first range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/starts_with)
    requires std::indirectly_comparable<I1, I2, Pred, Proj1, Proj2> constexpr bool starts_with(I1 first1, S1 last1, I2 first2, S2 last2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Checks whether the second range matches the prefix of the first range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/starts_with)
    requires std::indirectly_comparable<ranges::iterator_t<R1>, ranges::iterator_t<R2>, Pred, Proj1, Proj2> constexpr bool starts_with(R1&& r1, R2&& r2, Pred pred = {}, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Exchanges elements between first range [first1, first1 + M) and second range [first2, first2 + M) via ranges::iter_swap(first1 + i, first2 + i), where M = ranges::min(ranges::distance(first1, last1), ranges::distance(first2, last2)).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/swap_ranges)
    requires std::indirectly_swappable<I1, I2> constexpr swap_ranges_result<I1, I2> swap_ranges(I1 first1, S1 last1, I2 first2, S2 last2);
    /// Exchanges elements between first range [first1, first1 + M) and second range [first2, first2 + M) via ranges::iter_swap(first1 + i, first2 + i), where M = ranges::min(ranges::distance(first1, last1), ranges::distance(first2, last2)).
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/swap_ranges)
    requires std::indirectly_swappable<ranges::iterator_t<R1>, ranges::iterator_t<R2>> constexpr swap_ranges_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>> swap_ranges(R1&& r1, R2&& r2);
    /// Include `<algorithm>` to use `std::ranges::swap_ranges_result`.
    class swap_ranges_result;
    /// Applies the given function to a range and stores the result in another range, beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/transform)
    requires std::indirectly_writable<O, std::indirect_result_t<F&, std::projected<I, Proj>>> constexpr unary_transform_result<I, O> transform(I first1, S last1, O result, F op, Proj proj = {});
    /// Applies the given function to a range and stores the result in another range, beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/transform)
    requires std::indirectly_writable<O, std::indirect_result_t<F&, std::projected<ranges::iterator_t<R>, Proj>>> constexpr unary_transform_result<ranges::borrowed_iterator_t<R>, O> transform(R&& r, O result, F op, Proj proj = {});
    /// Applies the given function to a range and stores the result in another range, beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/transform)
    requires std::indirectly_writable<O, std::indirect_result_t<F&, std::projected<I1, Proj1>, std::projected<I2, Proj2>>> constexpr binary_transform_result<I1, I2, O> transform(I1 first1, S1 last1, I2 first2, S2 last2, O result, F binary_op, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Applies the given function to a range and stores the result in another range, beginning at result.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/transform)
    requires std::indirectly_writable<O, std::indirect_result_t<F&, std::projected<ranges::iterator_t<R1>, Proj1>, std::projected<ranges::iterator_t<R2>, Proj2>>> constexpr binary_transform_result<ranges::borrowed_iterator_t<R1>, ranges::borrowed_iterator_t<R2>, O> transform(R1&& r1, R2&& r2, O result, F binary_op, Proj1 proj1 = {}, Proj2 proj2 = {});
    /// Include `<algorithm>` to use `std::ranges::unary_transform_result`.
    class unary_transform_result;
    /// Eliminates all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/unique)
    ranges::subrange<I> unique(I first, S last, C comp = {}, Proj proj = {});
    /// Eliminates all except the first element from every consecutive group of equivalent elements from the range [first, last) and returns a subrange [ret, last), where ret is a past-the-end iterator for the new end of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/unique)
    requires std::permutable<ranges::iterator_t<R>> constexpr ranges::borrowed_subrange_t<R> unique(R&& r, C comp = {}, Proj proj = {});
    /// Copies the elements from the source range [first, last), to the destination range beginning at result in such a way that there are no consecutive equal elements. Only the first element of each group of equal elements is copied.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/ranges/unique_copy)
    auto unique_copy(...);
    /// Include `<algorithm>` to use `std::ranges::unique_copy_result`.
    class unique_copy_result;
  }
}
