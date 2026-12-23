/// Qualify names in `std` after including `<set>`.
namespace std {
  /// std::multiset is an associative container that contains a sorted set of objects of type Key. Unlike set, multiple keys with equivalent values are allowed. Sorting is done using the key comparison function Compare. Search, insertion, and removal operations have logarithmic complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset)
  class multiset {
    /// Returns an iterator to the first element of the multiset.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/begin)
    iterator begin();
    /// Returns an iterator to the first element of the multiset.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the multiset.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/count)
    size_type count(const K& x);
    /// Returns a reverse iterator to the first element of the reversed multiset. It corresponds to the last element of the non-reversed multiset. If the multiset is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed multiset. It corresponds to the element preceding the first element of the non-reversed multiset. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container constructed in-place with the given args.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/emplace)
    iterator emplace(Args&&... args);
    /// Inserts a new element into the container as close as possible to the position just before hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the multiset.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/end)
    iterator end();
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/get_allocator)
    allocator_type get_allocator();
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(const value_type& value);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(value_type&& value);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(iterator pos, const value_type& value);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(const_iterator pos, const value_type& value);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(const_iterator pos, value_type&& value);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(node_type&& nh);
    /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
    iterator insert(const_iterator pos, node_type&& nh);
    /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp. It is the same as value_comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/key_comp)
    key_compare key_comp();
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/lower_bound)
    iterator lower_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/lower_bound)
    iterator lower_bound(const K& x);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
    void merge(std::set<Key, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
    void merge(std::set<Key, C2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
    void merge(std::multiset<Key, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
    void merge(std::multiset<Key, C2, Allocator>&& source);
    /// Returns a reverse iterator to the first element of the reversed multiset. It corresponds to the last element of the non-reversed multiset. If the multiset is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed multiset. It corresponds to the element preceding the first element of the non-reversed multiset. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/swap)
    void swap(multiset& other);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/upper_bound)
    iterator upper_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/upper_bound)
    iterator upper_bound(const K& x);
    /// Returns the function object that compares the values. It is the same as key_comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/value_comp)
    std::multiset::value_compare value_comp();
  };
  /// std::set is an associative container that contains a sorted set of unique objects of type Key. Sorting is done using the key comparison function Compare. Search, removal, and insertion operations have logarithmic complexity. Sets are usually implemented as Red–black trees.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/set)
  class set {
    /// Returns an iterator to the first element of the set.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/begin)
    iterator begin();
    /// Returns an iterator to the first element of the set.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the set.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/count)
    size_type count(const K& x);
    /// Returns a reverse iterator to the first element of the reversed set. It corresponds to the last element of the non-reversed set. If the set is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed set. It corresponds to the element preceding the first element of the non-reversed set. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/emplace)
    std::pair<iterator, bool> emplace(Args&&... args);
    /// Inserts a new element into the container as close as possible to the position just before hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the set.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/end)
    iterator end();
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/get_allocator)
    allocator_type get_allocator();
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    std::pair<iterator, bool> insert(const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    std::pair<iterator, bool> insert(value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    iterator insert(iterator pos, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    iterator insert(const_iterator pos, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    iterator insert(const_iterator pos, value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    insert_return_type insert(node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    iterator insert(const_iterator pos, node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    std::pair<iterator, bool> insert(K&& x);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
    iterator insert(const_iterator pos, K&& x);
    /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp. It is the same as value_comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/key_comp)
    key_compare key_comp();
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/lower_bound)
    iterator lower_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/lower_bound)
    iterator lower_bound(const K& x);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
    void merge(std::set<Key, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
    void merge(std::set<Key, C2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
    void merge(std::multiset<Key, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
    void merge(std::multiset<Key, C2, Allocator>&& source);
    /// Returns a reverse iterator to the first element of the reversed set. It corresponds to the last element of the non-reversed set. If the set is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed set. It corresponds to the element preceding the first element of the non-reversed set. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/swap)
    void swap(set& other);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/upper_bound)
    iterator upper_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/upper_bound)
    iterator upper_bound(const K& x);
    /// Returns the function object that compares the values. It is the same as key_comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set/value_comp)
    std::set::value_compare value_comp();
  };
}
/// Qualify names in `std::pmr` after including `<set>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<set>`.
  namespace pmr {
    /// std::multiset is an associative container that contains a sorted set of objects of type Key. Unlike set, multiple keys with equivalent values are allowed. Sorting is done using the key comparison function Compare. Search, insertion, and removal operations have logarithmic complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset)
    class multiset {
      /// Returns an iterator to the first element of the multiset.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/begin)
      iterator begin();
      /// Returns an iterator to the first element of the multiset.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the multiset.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/count)
      size_type count(const K& x);
      /// Returns a reverse iterator to the first element of the reversed multiset. It corresponds to the last element of the non-reversed multiset. If the multiset is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed multiset. It corresponds to the element preceding the first element of the non-reversed multiset. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container constructed in-place with the given args.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/emplace)
      iterator emplace(Args&&... args);
      /// Inserts a new element into the container as close as possible to the position just before hint.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the multiset.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/end)
      iterator end();
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/get_allocator)
      allocator_type get_allocator();
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(const value_type& value);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(value_type&& value);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(iterator pos, const value_type& value);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(const_iterator pos, const value_type& value);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(const_iterator pos, value_type&& value);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(node_type&& nh);
      /// Inserts element(s) into the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/insert)
      iterator insert(const_iterator pos, node_type&& nh);
      /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp. It is the same as value_comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/key_comp)
      key_compare key_comp();
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/lower_bound)
      iterator lower_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/lower_bound)
      iterator lower_bound(const K& x);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
      void merge(std::set<Key, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
      void merge(std::set<Key, C2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
      void merge(std::multiset<Key, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/merge)
      void merge(std::multiset<Key, C2, Allocator>&& source);
      /// Returns a reverse iterator to the first element of the reversed multiset. It corresponds to the last element of the non-reversed multiset. If the multiset is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed multiset. It corresponds to the element preceding the first element of the non-reversed multiset. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/rend)
      reverse_iterator rend();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/swap)
      void swap(multiset& other);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/upper_bound)
      iterator upper_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/upper_bound)
      iterator upper_bound(const K& x);
      /// Returns the function object that compares the values. It is the same as key_comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multiset/value_comp)
      std::multiset::value_compare value_comp();
    };
    /// std::set is an associative container that contains a sorted set of unique objects of type Key. Sorting is done using the key comparison function Compare. Search, removal, and insertion operations have logarithmic complexity. Sets are usually implemented as Red–black trees.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/set)
    class set {
      /// Returns an iterator to the first element of the set.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/begin)
      iterator begin();
      /// Returns an iterator to the first element of the set.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the set.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/count)
      size_type count(const K& x);
      /// Returns a reverse iterator to the first element of the reversed set. It corresponds to the last element of the non-reversed set. If the set is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed set. It corresponds to the element preceding the first element of the non-reversed set. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/emplace)
      std::pair<iterator, bool> emplace(Args&&... args);
      /// Inserts a new element into the container as close as possible to the position just before hint.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the set.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/end)
      iterator end();
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/get_allocator)
      allocator_type get_allocator();
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      std::pair<iterator, bool> insert(const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      std::pair<iterator, bool> insert(value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      iterator insert(iterator pos, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      iterator insert(const_iterator pos, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      iterator insert(const_iterator pos, value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      insert_return_type insert(node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      iterator insert(const_iterator pos, node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      std::pair<iterator, bool> insert(K&& x);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/insert)
      iterator insert(const_iterator pos, K&& x);
      /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp. It is the same as value_comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/key_comp)
      key_compare key_comp();
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/lower_bound)
      iterator lower_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/lower_bound)
      iterator lower_bound(const K& x);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
      void merge(std::set<Key, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
      void merge(std::set<Key, C2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
      void merge(std::multiset<Key, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/merge)
      void merge(std::multiset<Key, C2, Allocator>&& source);
      /// Returns a reverse iterator to the first element of the reversed set. It corresponds to the last element of the non-reversed set. If the set is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed set. It corresponds to the element preceding the first element of the non-reversed set. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/rend)
      reverse_iterator rend();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/swap)
      void swap(set& other);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/upper_bound)
      iterator upper_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/upper_bound)
      iterator upper_bound(const K& x);
      /// Returns the function object that compares the values. It is the same as key_comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/set/value_comp)
      std::set::value_compare value_comp();
    };
  }
}
